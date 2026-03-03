import VersoManual
import MWE

open Verso.Genre Manual

def config : RenderConfig where
  emitTeX := false
  emitHtmlSingle := .immediately
  emitHtmlMulti := .no

def main := manualMain (%doc MWE) (config := config)
