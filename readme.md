
---

# **Terraform: VPC, Subnets & Instance Deployment (Config‑Driven Architecture)**

This Terraform configuration creates the following AWS resources in a fully parameterized and reusable way:

- A **VPC**
- Two **subnets**
- EC2 instances distributed across subnets based on user‑defined counts
- Support for **multiple OS types** (Amazon Linux, Ubuntu, etc.)
- User‑controlled AMI, instance type, hostname, and instance count

All customization happens **only in `variables.tf`**, making this configuration ideal for learning, portfolios, and modular infrastructure patterns.

---

## 🚀 **What This Configuration Does**

### **1. Creates a VPC**
The VPC CIDR is fully customizable:

```hcl
variable "vpc" {
  default = "10.0.0.0/16"
}
```

---

### **2. Creates Two Subnets**
You define the subnet names and CIDRs:

```hcl
variable "subnet_configs" {
  type = list(object({
    name = string
    cidr = string
  }))
  default = [
    { name = "subnet-a", cidr = "10.0.1.0/24" },
    { name = "subnet-b", cidr = "10.0.2.0/24" }
  ]
}
```

Terraform will create one subnet per object in this list.

---

### **3. Creates EC2 Instances Based on OS Profiles**
Each OS profile includes:

- hostname prefix  
- number of instances  
- AMI  
- instance type  

```hcl
variable "instance_configs" {
  type = list(object({
    hostname      = string
    count         = number
    ami           = string
    instance_type = string
  }))
  default = [
    { hostname = "aws-linux", count = 2, ami = "ami-02dfbd4ff395f2a1b", instance_type = "t3.micro" },
    { hostname = "ubuntu",    count = 2, ami = "ami-0b6c6ebed2801a5cb", instance_type = "t2.micro" }
  ]
}
```

This allows you to deploy **multiple OS types in one run**, each with its own instance count.

---

### **4. Controls Total Instances Per OS Group**
The `num-instance` variable allows you to define how many instances should be created for each OS type:

```hcl
variable "num-instance" {
  type = list(number)
  default = [ 4, 2 ]
}
```

- The first value corresponds to the first OS profile (`aws-linux`)
- The second value corresponds to the second OS profile (`ubuntu`)

This gives you **fine‑grained control** over scaling per environment.

---

## 🧩 **How Instances Are Distributed Across Subnets**

Instances are automatically distributed across subnets using modulo logic:

- Even index → subnet‑a  
- Odd index → subnet‑b  

This ensures **balanced distribution** without manually assigning subnet IDs.

---

## 🛠️ **What the User Needs to Edit**

Only modify values inside **`variables.tf`**:

| Variable | What to Change | Why |
|---------|----------------|-----|
| `vpc` | Update CIDR if needed | Customize VPC range |
| `subnet_configs` | Change subnet names & CIDRs | Control subnet layout |
| `instance_configs` | Change hostname, AMI, instance type, count | Define OS types & instance specs |
| `num-instance` | Adjust number of instances per OS group | Scale each OS environment |

No other files need modification.

---

## 📦 **Outputs**

You can extend outputs to include:

- Instance IDs  
- Private IPs  
- Public IPs  
- Subnet IDs  

This makes the module easy to integrate with ALBs, ASGs, RDS, or other components.

---

## ▶️ **How to Run**

```sh
terraform init
terraform plan
terraform apply
```

---

## 📘 **Summary**

This Terraform setup is designed for:

- Clean, modular infrastructure  
- Easy scaling per OS type  
- Balanced subnet distribution  
- Portfolio‑ready clarity  
- Beginner‑friendly variable‑only customization  

If you want, I can also generate:

- The full Terraform module  
- A diagram (ASCII or Mermaid)  
- A version with public/private subnets  
- A version with ALB or autoscaling  


