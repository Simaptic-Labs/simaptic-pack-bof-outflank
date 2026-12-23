import base64

from simaptic.server.core.module_context import ModuleContext
from simaptic.server.core.module_models import ModuleResult
from simaptic.server.utils.bof_packer import Packer

MODE_MAP = {
    "standard": 0,
    "extended": 1,
}


class Module:
    @staticmethod
    def generate(context: ModuleContext) -> ModuleResult:
        mode_str = context.params.get("Mode", "standard")
        mode = MODE_MAP.get(mode_str, 0)

        bof_data = context.read_source_bytes(context.module.bof.x64)
        b64_bof_data = base64.b64encode(bof_data).decode("utf-8")

        packer = Packer()
        packer.addshort(mode)  # s - mode (0=psx, 1=psxx)

        output = context.main_menu.modulesv2.format_bof_output(
            bof_data_b64=b64_bof_data,
            hex_data=packer.getbuffer_data(),
            beacon_language=context.beacon_language,
            obfuscate=context.obfuscate,
        )
        if isinstance(output, ModuleResult):
            return output
        return ModuleResult(data=output)
