export default {
  path: "/page1",
  redirect:"/page1/index",
  meta: {
    title: "旅游景点分布和热度分析"
  },
  children: [
    {
      path: "/page1/index",
      name: "page1",
      component: () => import("@/views/page1/index.vue"),
      meta: {
        title: "旅游景点分布和热度分析"
      }
    }
  ]
};
