# Seeds iniciais do CRM Novo
puts "Criando dados iniciais..."

# Super Admin (sem organização)
super_admin = Usuario.find_or_create_by!(email: "admin@crmnovo.com") do |u|
  u.full_name = "Super Administrador"
  u.password = "admin123"
  u.password_confirmation = "admin123"
  u.role = :super_admin
end
puts "✓ Super Admin criado: #{super_admin.email} / senha: admin123"

# Organização de exemplo
org = Organizacao.find_or_create_by!(owner_email: "empresa@exemplo.com") do |o|
  o.name = "Empresa Segurança Exemplo Ltda"
  o.cnpj = "12.345.678/0001-99"
  o.owner_name = "João Silva"
  o.phone = "(11) 99999-0000"
  o.status = :ativo
  o.plan = :profissional
  o.max_users = 10
  o.monthly_price = 197.00
  o.subscription_starts_at = 30.days.ago
  o.subscription_ends_at = 11.months.from_now
end
puts "✓ Organização criada: #{org.name}"

# Admin da organização
admin = Usuario.find_or_create_by!(email: "gerente@exemplo.com") do |u|
  u.full_name = "Maria Gerente"
  u.password = "senha123"
  u.password_confirmation = "senha123"
  u.role = :admin
  u.organizacao = org
end
puts "✓ Admin criado: #{admin.email} / senha: senha123"

# Usuário comum
usuario = Usuario.find_or_create_by!(email: "vendedor@exemplo.com") do |u|
  u.full_name = "Carlos Vendedor"
  u.password = "senha123"
  u.password_confirmation = "senha123"
  u.role = :user
  u.organizacao = org
end
puts "✓ Usuário criado: #{usuario.email} / senha: senha123"

# Leads de exemplo
leads_data = [
  { name: "Pedro Almeida", company: "Casa Lar", phone: "(11) 98765-4321", status: :novo, temperature: :quente, business_type: :monitoramento_comodato, estimated_value: 1500, city: "São Paulo", state: "SP" },
  { name: "Ana Souza", company: "Mercado Central", phone: "(11) 91234-5678", status: :qualificado, temperature: :morno, business_type: :venda_equipamentos, estimated_value: 8000, city: "Campinas", state: "SP" },
  { name: "Roberto Costa", company: "Industria MetalFort", phone: "(21) 99876-5432", status: :proposta, temperature: :quente, business_type: :projeto, estimated_value: 25000, city: "Rio de Janeiro", state: "RJ" },
  { name: "Lucia Ferreira", company: "Condomínio Belas Vistas", phone: "(11) 93456-7890", status: :ganho, temperature: :quente, business_type: :monitoramento_apenas, monthly_value: 450, city: "São Paulo", state: "SP" },
  { name: "Marcos Lima", company: "Escritório Lima & Associados", phone: "(31) 92345-6789", status: :perdido, temperature: :frio, business_type: :monitoramento_comodato, estimated_value: 3000, city: "Belo Horizonte", state: "MG", loss_reason: "Preço" }
]

leads_data.each do |dados|
  Lead.find_or_create_by!(name: dados[:name], organizacao: org) do |l|
    l.assign_attributes(dados)
    l.origin = :indicacao
  end
end
puts "✓ #{leads_data.size} Leads criados"

# Cupom de exemplo
Cupom.find_or_create_by!(code: "BEMVINDO20") do |c|
  c.discount_percentage = 20.0
  c.valid_from = Date.today
  c.valid_until = 6.months.from_now
  c.max_uses = 100
  c.used_count = 0
  c.status = :ativo
end
puts "✓ Cupom BEMVINDO20 criado (20% desconto)"

puts "\n✅ Seeds concluídos com sucesso!"
puts "\nAcessos:"
puts "  Super Admin: admin@crmnovo.com / admin123"
puts "  Admin Org:   gerente@exemplo.com / senha123"
puts "  Vendedor:    vendedor@exemplo.com / senha123"
