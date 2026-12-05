run "nome_valido" {
  command = plan
  variables {
    prefixo = "curso"
  }
  assert {
    condition     = output.nome_planejado == "curso-logs"
    error_message = "O output deve acrescentar -logs ao prefixo."
  }
}
run "entrada_invalida" {
  command = plan
  variables {
    prefixo = "Curso!"
  }
  expect_failures = [var.prefixo]
}
