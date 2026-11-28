#Projeto 2 Banco de dados
#Perguntas

# Quantidade de dependentes
select count(*) as Quantidade from tbdependente; 

# Quantidade de dependentes por sexo
select count(*) as Quantidade, SxDep as Sexo from tbdependente group by SxDep; 

# Quantidade de clientes da região sul
select sum(Clientes) as ClientesDoSul from (
	select count(NmCli) as Clientes, Estado from tbvendas 
	where Estado in ('Rio Grande do Sul','Santa Catarina','Paraná')
	group by Estado
) as SelectCliRegiaoSul;

# Uma descrição breve dos produtos da empresa (codigo, nome, tipo)
select CdPro as Codigo, NmPro as Produto, TpPro as Tipo
from tbvendas;

# Quais os 5 produtos mais vendidos, em quantidade, de 2021?
select Qtd as Quantidade, CdPro as Codigo, NmPro as Produto, DtVen as Data from tbvendas 
where DtVen between '2021-01-01' and '2021-12-31'
order by Quantidade desc limit 5;

# Nome, Nome em Maiúsculo e Nome em Minúsculo, dos vendedores do sexo feminino
select NmVdd as Nome, upper(NmVdd) as Nome_Mai, lower(NmVdd) as Nome_Min
from tbvendedor where SxVdd = 0;

# Nome e idade de todos os dependentes, ordenados do mais velho para o mais novo
select NmDep as Nome, timestampdiff(YEAR,DtNasc,current_date()) as Idade  
from tbdependente order by Idade Desc;

# Somatório do Valor Total de Vendas (concluídas e não deletadas) por Estado
select Estado, sum(VrUnt*Qtd) as Total_Vendas from tbvendas
where status = 'Concluído' and deletado = 0
group by Estado 
order by Total_Vendas desc;

# Somatório de Unidades Vendidas (concluídas e não deletadas) por Produto
select NmPro as Produto, sum(VrUnt*Qtd) as Total_Vendas from tbvendas
where status = 'Concluído' and deletado = 0
group by Produto order by Total_Vendas desc;

# Média do Valor Total de Vendas por Estado
select Estado, cast(avg(Qtd * VrUnt) as decimal(10,2)) as Media_Venda 
from tbvendas group by Estado
order by Media_Venda;

# Nome dos clientes que compram o produto 1
select NmCli as Clientes from tbvendas where CdPro = 1 group by NmCli;

# Quantidade mínima e qual o respectivo produto
select NmPro as Produto, Qtd as Quantidade 
from tbvendas where Qtd in (
	select min(Qtd) from tbvendas
);

# Uma descrição detalhada dos produtos da empresa (codigo, nome, tipo, Qtd em Estoque)
select E.CdPro as Codigo, E.QtdPro as Quantidade, V.NmPro as Nome, V.TpPro as Tipo 
from tbestoqueproduto E
inner join tbvendas V
on E.CdPro = V.CdPro
group by V.CdPro, V.NmPro, V.TpPro, E.QtdPro;

# Nome dos Vendedores que realizaram determinadas Vendas (Codigo da Venda, Data da Venda, Produto e nome do vendedor)
select Vdd.NmVdd as Vendedor, Vds.CdVen as CodVenda, 
	   Vds.DtVen as DataVenda, Vds.NmPro as Produto  
from tbvendedor Vdd
left join tbvendas Vds
on Vdd.CdVdd = Vds.CdVdd
order by DataVenda desc;

# Relação com o nome dos vendedores e seus respectivos filhos (dependentes - nome e data de nascimento) -- montar uma view com estes dados
create view view_vendedor_dependentes as
	select V.NmVdd as Vendedor, D.NmDep as Dependente, D.DtNasc as DataNasc
	from tbvendedor V
	inner join tbdependente D
	on D.CdVdd = V.CdVdd;
select * from view_vendedor_dependentes;
    

# Criar uma view com informações de vendas, produto, estoque, cliente, vendedores (apenas concluídas e não deletadas)
create view view_info_vendas_concluida_naodel as
	select vds.Dtven as Data, vds.NmPro as Produto, vds.Qtd as Estoque, vds.nmCli as Cliente, vdd.NmVdd as Vendedor 
	from tbvendas vds
	left join tbvendedor vdd    
	on vdd.CdVdd = vds.CdVdd
	where vds.status = 'Concluido' and
		  vds.deletado = 0;
      
select * from view_info_vendas_concluida_naodel;

# View de quantidade de vendas por canal
create view view_vendas_por_canal as
	select NmCanalVendas, count(*) from tbvendas group by NmCanalVendas;
    
select * from view_vendas_por_canal;    