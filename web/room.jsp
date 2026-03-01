<%--
  Created by IntelliJ IDEA.
  User: DELL
  Date: 2023/3/6
  Time: 14:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>客房信息管理</title>
    <script src="js/vue.js"></script><!-- 先引入vue在引入index -->
    <script src="js/index.js"></script>
    <script src="js/axios.js"></script>
    <link rel="stylesheet" href="css/index.css"/>

</head>
<body>
<div id="box">
    <el-button type="primary" @click="addRoomPanel">创建客房信息</el-button>
    <el-button type="primary" @click="batchDelPanel">批量删除</el-button>
    <el-table :data="roomList" style="width: 100%" @selection-change="ChangeFun">
        <el-table-column type="selection" width="55"></el-table-column>
        <el-table-column prop="rname" label="客房名称"></el-table-column>
        <el-table-column prop="image" label="客房图片">
            <template slot-scope="scope">
                <img height="100px" width="200px" :src="scope.row.image">
            </template>
        </el-table-column>

        <el-table-column prop="price" label="客房价格"></el-table-column>
        <el-table-column prop="createdate" label="创建日期"></el-table-column>
        <el-table-column prop="tname" label="客房类型"></el-table-column>
        <el-table-column fixed="right" label="操作" width="100">
            <%--            scope:这一行所有的数据都存在于scope中--%>
            <template slot-scope="scope">
                <el-button type="text" size="small" @click="edit(scope.row)">编辑</el-button>
                <el-button type="text" size="small" @click="del(scope.row.rid)">删除</el-button>
            </template>
        </el-table-column>
    </el-table>

    <el-pagination
            @size-change="handleSizeChange"<%--    切换一页多少条触发        --%>
            @current-change="handleCurrentChange"<%--    切换页码触发        --%>
            :current-page="currentPage" <%--  当前的页码数  --%>
            :page-sizes="[5, 10, 15, 20]"<%--一页显示多少条--%>
            :page-size="pageSize"
            layout="total, sizes, prev, pager, next, jumper"
            :total="total">
    </el-pagination>

    <el-dialog title="删除提示框" :visible.sync="delRoomVis" width="30%">
        <span>确定删除吗？</span>
        <span slot="footer" class="dialog-footer">
    <el-button @click="delRoomVis = false">取 消</el-button>
    <el-button type="primary" @click="delRoom">确 定</el-button>
        </span>
    </el-dialog>

    <el-dialog title="批量删除提示框" :visible.sync="batchDelRoom" width="30%">
        <span>确定删除吗？</span>
        <span slot="footer" class="dialog-footer">
    <el-button @click="batchDelRoom = false">取 消</el-button>
    <el-button type="primary" @click="batchDel">确 定</el-button>
        </span>
    </el-dialog>

    <el-dialog title="编辑提示框" :visible.sync="editRoomVis" width="53%">
        <el-form :model="room" label-width="100px">
            <el-form-item label="客房名称">
                <el-input v-model="room.rname" width="319px"></el-input>
            </el-form-item>
            <el-form-item label="客房价格">
                <el-input v-model="room.price" width="319px"></el-input>
            </el-form-item>

            <el-form-item label="类型">
                <el-select v-model="room.tid" placeholder="请选择">
                    <el-option v-for="item in typeList" :label="item.tname" :value="item.tid">
                    </el-option>
                </el-select>
            </el-form-item>
        </el-form>
        <span slot="footer" class="dialog-footer">
    <el-button @click="editRoomVis = false">取 消</el-button>
    <el-button type="primary" @click="editRoom">确 定</el-button>
        </span>
    </el-dialog>

    <el-dialog title="新增提示框" :visible.sync="addRoomVis" width="53%">
        <el-form :model="room" label-width="100px">
            <el-form-item label="客房名称">
                <el-input v-model="room.rname" width="319px"></el-input>
            </el-form-item>
            <%--            图片上传--%>
            <el-form-item label="客房图片">
                <el-upload action="" :http-request="pushImg" list-type="picture-card">
                    <i slot="default" class="el-icon-plus"></i>
                    <div slot="file" slot-scope="{file}">
                        <img class="el-upload-list__item-thumbnail" :src="file.url">
                    </div>
                </el-upload>
            </el-form-item>
            <el-form-item label="客房价格">
                <el-input v-model="room.price" width="319px"></el-input>
            </el-form-item>

            <el-form-item label="类型">
                <el-select v-model="room.tid" placeholder="请选择">
                    <el-option v-for="item in typeList" :label="item.tname" :value="item.tid">
                    </el-option>
                </el-select>
            </el-form-item>
        </el-form>
        <span slot="footer" class="dialog-footer">
    <el-button @click="addRoomVis = false">取 消</el-button>
    <el-button type="primary" @click="addRoom">确 定</el-button>
        </span>
    </el-dialog>
</div>
<script>
    new Vue({
        el: "#box",
        data: {
            roomList: [],
            total: 0,//数据总量
            currentPage: 1,//当前页码
            pageSize: 5,//一页显示多少条
            delRoomVis: false,
            rid: "",
            checkBoxData: [],//存储rid,
            batchDelRoom: false,//控制批量删除面板
            editRoomVis: false,//编辑面板关闭
            room: {
                rname: "",
                price: "",
                tid: ""
            },
            typeList: [],
            addRoomVis: false,//新增面板
            file: {},
            num:""
        },
        methods: {
            handleChange(){},
            //上传图片函数
            pushImg: function (param) {
                this.file = param.file;
            },
            //点击新增提示框的确定按钮：发送请求
            addRoom: function () {
                var room = this.room;
                var file = this.file;
                //将room转换为JSON字符串
                var roomJson = JSON.stringify(room);
                //相当于后端的map集合，key-value形式
                var formData = new FormData();
                formData.append("roomJson", roomJson);
                formData.append("file", file)
                let option={
                    url:"room",//相当于路径
                    method:"POST",//请求的方式
                    data:formData//数据
                }
                var that = this;
                axios(option).then(function (res) {
                    if (res.data.status) {
                        that.addRoomVis = false;
                        that.selectAllRoom();
                    } else {
                        that.addRoomVis = false;
                        that.$message.error(res.data.message)
                    }
                })
            },
            //打开新增面板
            addRoomPanel: function () {
                this.room = {}
                this.addRoomVis = true;
                //查询类别
                this.selectAllType();
            },
            //查询所有客房类型
            selectAllType: function () {
                var that = this;//相当于把data中的属性，定义为全局变量
                axios.get("selectAllType").then(function (res) {
                    if (res.data.status) {
                        that.typeList = res.data.list;//对typeList属性进行赋值
                    } else {
                        alert(res.data.message)
                    }
                })
            },
            //点击确定
            editRoom: function () {
                var rid = this.room.rid
                var rname = this.room.rname
                var price = this.room.price
                var tid = this.room.tid;
                console.log(rid + "," + rname + "," + price + "," + tid)
                var that = this;
                axios.get("editRoom?rid=" + rid + "&rname=" + rname + "&price=" + price + "&tid=" + tid).then(function (res) {
                    if (res.data.status) {
                        that.editRoomVis = false;
                        that.selectAllRoom();
                    } else {
                        alert(res.data.message)
                    }
                })
            },
            //点击编辑按钮
            edit: function (room) {
                this.room = room
                this.editRoomVis = true;
                this.selectAllType();
            },
            ChangeFun: function (arr) {
                this.checkBoxData = [];//防止追加问题
                //arr:数组
                for (let i = 0; i < arr.length; i++) {
                    // this.checkBoxData.push(arr[i].rid)
                    this.checkBoxData.push(arr[i].rid)
                }
                console.log(this.checkBoxData)
            },
            //点击批量删除按钮
            batchDelPanel: function () {
                this.batchDelRoom = true;
            },
            //点击批量删除面板中的确定按钮
            batchDel: function () {

                var jsonCheck = this.checkBoxData;
                var that = this;
                axios.post("batchdelRoom", "jsonCheck=" + jsonCheck).then(function (res) {
                    if (res.data.status) {
                        that.batchDelRoom = false;
                        that.selectAllRoom();
                    } else {
                        that.$message.error(res.data.message)
                    }
                })

            },
            //一页显示多少条
            handleSizeChange: function (val) {
                this.pageSize = val
                this.selectAllRoom();
            },
            //当前页码
            handleCurrentChange: function (val) {
                this.currentPage = val;
                this.selectAllRoom();
            },

            //查询所有客房信息
            selectAllRoom: function () {
                var currentPage = this.currentPage;
                var pageSize = this.pageSize
                var that = this;//相当于把data中的属性，定义为全局变量
                axios.get("selectAllRoom?currentPage=" + currentPage + "&pageSize=" + pageSize).then(function (res) {
                    if (res.data.status) {
                        that.roomList = res.data.list;//对typeList属性进行赋值
                        that.total = res.data.total;
                        //  this.total
                        // var that = this
                        // that.total  =this.total
                    } else {
                        that.$message.error(res.data.message)
                    }
                })
            },
            //点击删除按钮
            del: function (rid) {
                this.rid = rid
                this.delRoomVis = true;
            },
            //点击删除提示框中的确定按钮
            delRoom: function () {
                var rid = this.rid;
                var that = this;
                axios.get("delRoom?rid=" + rid).then(function (res) {
                    if (res.data.status) {
                        that.delRoomVis = false;
                        that.selectAllRoom();
                    } else {
                        that.$message.error(res.data.message)
                    }
                })
            }
        },
        mounted: function () {
            this.selectAllRoom();
        }
    })
</script>
</body>
</html>
