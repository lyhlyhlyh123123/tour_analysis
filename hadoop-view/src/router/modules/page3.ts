export default {
  path: "/page3",
  redirect:"/page3/index",
  meta: {
    title: "旅游评分和星级分析"
  },
  children: [
    {
      path: "/page3/index",
      name: "page3",
      component: () => import("@/views/page3/index.vue"),
      meta: {
        title: "旅游评分和星级分析"
      }
    }
  ]
};
