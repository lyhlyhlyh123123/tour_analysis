export default {
  path: "/page2",
  redirect:"/page2/index",
  meta: {
    title: "旅游指标分析"
  },
  children: [
    {
      path: "/page2/index",
      name: "page2",
      component: () => import("@/views/page2/index.vue"),
      meta: {
        title: "旅游指标分析"
      }
    }
  ]
};
