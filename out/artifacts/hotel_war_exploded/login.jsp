<%--
  Created by IntelliJ IDEA.
  User: 关关
  Date: 2023/11/7
  Time: 14:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="utf-8">
    <title></title>
    <script src="/js/vue.js"></script>
    <script src="/js/index.js"></script>
    <script src="/js/axios.js"></script>
    <link rel="stylesheet" href="css/index.css">
    <style>
        #box {
            width: 400px;
            height: 260px;
            margin: 200px auto;
        }
        .el-input {
            width: 200px;
        }
        body {
            background-image: url("image/2.jpg");
            background-size: cover;
        }
    </style>
</head>
<body>
<div id="box">
    <!-- ref函数，获取user的规则 -->
    <el-form :model="user" label-width="100px" :rules="rules" ref='user'>
        <el-form-item label="账号" prop="username">
            <!-- prop代表验证规则绑定，绑定的绑定规则名称要与表单双向绑定的变量名保持一致 -->
            <el-input v-model="user.username"></el-input>
        </el-form-item>
        <el-form-item label="密码" prop="password">
            <el-input v-model="user.password"></el-input>
        </el-form-item>
        <el-form-item>
            <el-button @click="login('user')">提交</el-button>
        </el-form-item>
    </el-form>

</div>

<script>
    new Vue({
        el: "#box",
        data: {
            user: {
                username: '',
                password: '',

            },
            //定义表单规则的属性
            rules: {
                username: [{
                    required: true, //开启验证
                    message: '账号不能为空', //提示信息
                    trigger: 'blur' //触发器,blur失去焦点
                },
                    {
                        min: 3,
                        max: 5,
                        message: '长度在 3 到 5 个字符',
                        trigger: 'blur'
                    } //一个{}代表一个验证规则，name有两个验证规则
                ],
                password: [{
                    required: true, //开启验证
                    message: '密码不能为空', //提示信息
                    trigger: 'blur' //触发器,blur失去焦点
                },
                    {
                        min: 3,
                        max: 10,
                        message: '长度在 3 到 10 个字符',
                        trigger: 'blur'
                    } //一个{}代表一个验证规则，name有两个验证规则
                ]
            }
        },
        methods: {
            login: function(user) {
                //this.$refs[formName]获取
                this.$refs[user].validate((valid) => {
                    if (valid) {
                        var username = this.user.username;
                        var password = this.user.password;
                        axios.get("login?username="+username+"&password="+password).then(function(res){
                            // console.log(res)
                            if(res.data.status){
                                //跳转到主页
                                location.href = "index.jsp";
                            }else{
                                alert(res.data.message);
                            }

                        })
                    } else {
                        alert("按规则填写");
                    }
                })

            }

        }
    })
</script>
</body>
</html>