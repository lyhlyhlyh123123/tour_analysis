export default {
  path: "/page5",
  redirect:"/page5/index",
  meta: {
    title: "旅游收入分析"
  },
  children: [
    {
      path: "/page5/index",
      name: "page5",
      component: () => import("@/views/page5/index.vue"),
      meta: {
        title: "旅游收入分析"
      }
    }
  ]
};
