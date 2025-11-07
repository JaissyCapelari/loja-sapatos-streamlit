import streamlit as st
import mysql.connector
import pandas as pd

def conectar():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="123456",
        database="loja_sapatos"
    )

def listar_clientes():
    con = conectar()
    df = pd.read_sql("SELECT * FROM cliente", con)
    con.close()
    return df

def listar_produtos():
    con = conectar()
    df = pd.read_sql("SELECT * FROM produto", con)
    con.close()
    return df

def inserir_cliente(nome, tipo, cpf, telefone, email, cidade):
    con = conectar()
    cursor = con.cursor()
    cursor.execute("""
        INSERT INTO cliente (nome, tipo_pessoa, cpf, telefone, email, cidade)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (nome, tipo, cpf, telefone, email, cidade))
    con.commit()
    con.close()

def inserir_produto(codigo, descricao, preco, qtd_minima):
    con = conectar()
    cursor = con.cursor()
    cursor.execute("""
        INSERT INTO produto (codigo, descricao, preco_venda, qtd_minima)
        VALUES (%s, %s, %s, %s)
    """, (codigo, descricao, preco, qtd_minima))
    con.commit()
    con.close()

st.set_page_config(page_title="Loja de Sapatos", page_icon="👟", layout="centered")

st.title("Shoes confort - Loja de Sapatos")
menu = st.sidebar.selectbox("Escolha uma opção:", ["Início", "Cadastrar Cliente", "Cadastrar Produto", "Listar Clientes", "Listar Produtos"])

if menu == "Início":
    st.write("Use o menu lateral para cadastrar e visualizar dados do banco.")

elif menu == "Cadastrar Cliente":
    st.subheader("🧍 Cadastro de Cliente")
    nome = st.text_input("Nome")
    tipo = st.selectbox("Tipo de Pessoa", ["FISICA", "JURIDICA"])
    cpf = st.text_input("CPF (ou CNPJ)")
    telefone = st.text_input("Telefone")
    email = st.text_input("Email")
    cidade = st.text_input("Cidade")

    if st.button("Salvar Cliente"):
        if nome and cpf:
            inserir_cliente(nome, tipo, cpf, telefone, email, cidade)
            st.success("Cliente cadastrado com sucesso! ✅")
        else:
            st.warning("Preencha pelo menos o nome e CPF/CNPJ.")

elif menu == "Cadastrar Produto":
    st.subheader("👞 Cadastro de Produto")
    codigo = st.text_input("Código do Produto")
    descricao = st.text_input("Descrição")
    preco = st.number_input("Preço de Venda", min_value=0.0, format="%.2f")
    qtd_minima = st.number_input("Quantidade Mínima", min_value=0)

    if st.button("Salvar Produto"):
        if codigo and descricao:
            inserir_produto(codigo, descricao, preco, qtd_minima)
            st.success("Produto cadastrado com sucesso! ✅")
        else:
            st.warning("Preencha o código e a descrição.")

elif menu == "Listar Clientes":
    st.subheader("📋 Lista de Clientes")
    df = listar_clientes()
    st.dataframe(df)

elif menu == "Listar Produtos":
    st.subheader("📦 Lista de Produtos")
    df = listar_produtos()
    st.dataframe(df)
