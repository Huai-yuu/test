<%--
  Created by IntelliJ IDEA.
  User: 23804
  Date: 2023/11/8
  Time: 11:38
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <script src="js/vue.js"></script>
    <script src="js/index.js"></script>
    <link rel="stylesheet" href="css/index.css">
    <script src="js/axios.js"></script>
</head>
<body>
<div id="box">
    <%--    增加按钮--%>
    <el-button type="primary" @click="openAddPanel">创建类别</el-button>
    <%--   :data="tableData"对象型数组 --%>
    <el-table :data="typeList" style="width: 100%">
        <el-table-column prop="tname" label="客房类型">

        </el-table-column>

        <el-table-column prop="createdate" label="创建日期">

        </el-table-column>

        <el-table-column fixed="right" label="操作">
            <%--            slot-scope="scope" scope：代表表格中的所有数据--%>
            <template slot-scope="scope">
                <el-button type="text" size="small" @click="openEditPanel(scope.row)">编辑</el-button>
                <el-button type="text" size="small" @click="del(scope.row.tid)">删除</el-button>
            </template>
        </el-table-column>

    </el-table>
    <%--        提示框  :visible.sync控制弹出框是否打开--%>
    <el-dialog title="提示" :visible.sync="delVisible" width="30%">
        <span>确定删除吗</span>
        <span slot="footer" class="dialog-footer">
    <el-button @click="delVisible = false">取 消</el-button>
    <el-button type="primary" @click="delType">确 定</el-button>
  </span>
    </el-dialog>
    <%--    新增提示框--%>
    <el-dialog title="创建类别提示框" :visible.sync="addVisible" width="30%">
        <%--信息 ： 表单--%>
        <el-form :model="type" label-width="80px">
            <el-form-item label="类型名称">
                <el-input v-model="type.tname">

                </el-input>
            </el-form-item>
        </el-form>
        <span slot="footer" class="dialog-footer">
    <el-button @click="addVisible = false">取 消</el-button>
    <el-button type="primary" @click="addType">确 定</el-button>
  </span>
    </el-dialog>
    <%--    修改提示框--%>
    <el-dialog title="编辑类别提示框" :visible.sync="editVisible" width="30%">
        <%--信息 ： 表单--%>
        <el-form :model="type" label-width="80px">
            <el-form-item label="类型名称">
                <el-input v-model="type.tname">

                </el-input>
            </el-form-item>
        </el-form>
        <span slot="footer" class="dialog-footer">
    <el-button @click="editVisible = false">取 消</el-button>
    <el-button type="primary" @click="editType">确 定</el-button>
  </span>
    </el-dialog>
</div>

<script>
    new Vue({
        el: "#box",
        data: {
            tid: "",
            typeList: [],
            delVisible: false,//控制删除类别提示框
            addVisible: false,//控制创建类别提示框
            type: {
                tname: ""
            },
            editVisible: false//编辑类别提示框
        },
        methods: {
            selectAllType: function () {
                //预加载函数在页面启动后开始执行，赋值完毕
                //请求：请求需要处理大量的数据，当请求完成时，预加载函数已经加载完毕。预加载函数>请求
                //this相当于局部变量
                var that = this;//把this定义成全局变量
                axios.get("selectAllType").then(function (res) {
                    if (res.data.status) {
                        that.typeList = res.data.list;//将查询到的集合绑定给变量
                    } else {
                        //axios中提供报错的形式
                        that.$message.error(res.data.message)
                    }
                })
            },
            del: function (tid) {
                this.delVisible = true;
                this.tid = tid;
            },
            delType: function () {
                var tid = this.tid;
                var that = this;
                //发送请求
                axios.get("delType?tid=" + tid).then(function (res) {
                    if (res.data.status) {
                        that.selectAllType();
                        that.delVisible = false;
                    } else {
                        //axios中提供报错的形式
                        that.$message.error(res.data.message)
                    }
                })
            },
            //新增操作
            openAddPanel: function () {
                this.addVisible = true;
                this.type.tname = "";//清空上一次输入框中的内容
            },
            addType: function () {
                var tname = this.type.tname;
                var that = this;
                axios.get("addType?tname=" + tname).then(function (res) {
                    if (res.data.status) {
                        that.selectAllType();
                        that.addVisible = false;//把弹出框关闭
                    } else {
                        that.$message.error(res.data.message)
                    }
                })
            },
            // 修改操作
            openEditPanel: function (type) {
                this.editVisible = true;
                this.type = type;
            },
            editType: function () {
                var tname = this.type.tname;
                var tid = this.type.tid;
                var that = this;
                axios.get("editType?tid=" + tid + "&tname=" + tname).then(function (res) {
                    if (res.data.status) {
                        that.selectAllType();
                        that.editVisible = false;//把弹出框关闭
                    } else {
                        that.$message.error(res.data.message)
                    }
                })
            }
        },
        //预加载函数
        mounted: function () {
            this.selectAllType();
        }
    })
</script>
</body>
</html>
