<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>$Title$</title>
    <script src="js/vue.js"></script>
    <script src="js/index.js"></script>
    <link rel="stylesheet" href="css/index.css">
    <script src="js/axios.js"></script>
    <style>
        * {
            margin: 0px;
            padding: 0px;
        }

        html, body, #box, .el-container, .el-menu {
            height: 100%;
        }

        .el-header {
            background-color: #B3C0D1;
            color: #333;
            text-align: center;
            line-height: 60px;
        }

        .el-aside {
            background-color: #D3DCE6;
            color: #333;
            text-align: center;
            line-height: 200px;
        }

        .el-main {
            background-color: #E9EEF3;
            color: #333;
            text-align: center;
            line-height: 160px;
        }

        body > .el-container {
            margin-bottom: 40px;
        }
        a{
            text-decoration: none;
            /*去掉下划线*/
            color: white;
        }
        .logo{
            float: left;
        }
        .logout{
            float: right;
        }
    </style>
</head>
<body>
<div id="box">
    <el-container>
        <el-header>
            <h2 class="logo">客房管理系统</h2>
            <div class="logout">
                <%--                    <%=request.getAttribute("name")%>--%>
                <span>欢迎:${name}</span>
                <a href="LogoutServlet">注销</a>
            </div>
        </el-header>
        <el-container>
            <el-aside width="200px">
                <el-menu
                <%--             default-active默认打开哪个页面           --%>
                        default-active="1"
                        class="el-menu-vertical-demo"
                        background-color="#545c64"
                        text-color="#fff"
                        active-text-color="#ffd04b">
                    <el-menu-item index="1">
                        <%--                        图标--%>
                        <a href="type.jsp" target="main">
                            <i class="el-icon-menu"></i>
                            <span slot="title">客房类型管理</span>
                        </a>
                    </el-menu-item>
                    <%--                    disabled 不允许点击--%>
                    <el-menu-item index="2">
                        <a href="room.jsp" target="main">
                            <i class="el-icon-document"></i>
                            <span slot="title">客房信息管理</span>
                        </a>
                    </el-menu-item>
                    <el-menu-item index="3">
                        <a href="order.jsp" target="main">
                            <i class="el-icon-setting"></i>
                            <span slot="title">预约审核</span>
                        </a>
                    </el-menu-item>
                </el-menu>
            </el-aside>
            <el-main>
                <iframe name="main" width="95%" height="650px" frameborder="0"></iframe>
            </el-main>
        </el-container>
    </el-container>
</div>
<script>
    new Vue({
        el: "#box"
    })
</script>
</body>
</html>
