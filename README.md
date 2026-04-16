# 🌧️ Campus Drainage Network Optimization | 校园排水管网定线优化

## 📌 Project Overview | 项目简介
This project focuses on the optimization of campus drainage network layout using heuristic algorithms such as Genetic Algorithm (GA) and Particle Swarm Optimization (PSO). The objective is to design an efficient drainage network under different constraints and optimization goals.

本项目基于遗传算法（GA）与粒子群算法（PSO），对校园排水管网进行定线优化设计。在不同约束条件下，实现排水网络长度或成本的最优配置。

---

## 🎯 Optimization Cases | 优化场景

Four cases are considered in this project:

本项目共设计四种优化情景：

- **Case 1**: Unlimited outlets, minimize total pipe length  
  不限制出水口数量，最小化管网总长度  

- **Case 2**: Limited outlets, minimize total pipe length  
  限制出水口数量，最小化管网总长度  

- **Case 3**: Unlimited outlets, minimize total cost  
  不限制出水口数量，最小化管网总成本  

- **Case 4**: Limited outlets, minimize total cost  
  限制出水口数量，最小化管网总成本  

---

## 📂 File Structure | 文件结构

### 🔹 Main Programs | 主程序
- `main1.m` → Case 1
- `main2.m` → Case 2
- `main3.m` → Case 3
- `main4.m` → Case 4

### 🔹 Objective Functions | 目标函数
- `aimFcn_1.m` → Case 1 & 2
- `aimFcn_2.m` → Case 3 & 4

### 🔹 Optimization Algorithms | 优化算法
- `GA.m` → Genetic Algorithm
- `PSO.m` → Particle Swarm Optimization

### 🔹 Supporting Functions | 辅助函数
- `getDirection.m` → 获取方向向量  
- `myMapminmax.m` → 数据归一化  
- `levy.m` → 莱维飞行（随机游走）  
- `checkX.m` → 约束条件判断  

### 🔹 Visualization | 可视化
- `drawPC.m` → 三维路径绘制  
- `drawPC1.m` → 管径与节点关系图  

### 🔹 Data & Results | 数据与结果
- `data.xlsx` → 输入数据  
- `results_visualization_模型结果可视化/` → 输出图像  

---

## 🚀 How to Run | 运行方法

```matlab
% Example: Run Case 1
main1
```
Simply run any of the main files to execute a specific optimization case.

运行对应的 main*.m 文件即可执行对应优化场景。

---

## 📊 Output | 输出结果

The project generates:
	•	Optimized drainage network layout
	•	Pipe connections and node matching
	•	Visualization of results

项目输出包括：
	•	最优排水管网布局
	•	管道连接关系
	•	可视化图像结果

---

## 🛠️ Methods | 方法
	•	Genetic Algorithm (GA)
	•	Particle Swarm Optimization (PSO)
	•	Levy Flight-based random search

---

## 📄 Report | 项目报告
	•	Drainage_Network_Optimization_Report_清华校园雨水管网定线优化.docx
	•	Node_Layout_Map_节点编号图.pdf

---

## 👤 Author | 作者

Althea He

---

## 📌 Notes | 备注

This project is developed for academic research and coursework in environmental engineering and optimization.

本项目为环境工程与优化算法课程/科研项目成果。
