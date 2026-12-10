# Community EKI setup for iiQKA.OS2

The community EKI wrapper builds on the KUKA RSI SDK. Follow the official [networking and RSI setup instructions](https://github.com/kuka-ros/kuka_external_control_sdk/blob/master/kuka_external_control_sdk_common/doc/iiqka_os2_setup.md) first. The iiQWorks.Sim project also needs the **iiQKA.EthernetKRL** option package.

## EKI server setup

1. Import [`EkiKSSinterface.xml`](../krc_setup/iiqka_os2/Config/EthernetKRL/Ethernet%20configuration/EkiKSSinterface.xml) in iiQWorks.Sim under **Home > Devices > Option packages > iiQKA.EthernetKRL > Context**.
2. Import [`Program/EKIServer/`](../krc_setup/iiqka_os2/Program/EKIServer/) into `KRC/R1/Program` in the **Program** tab.
3. In `KRC/R1/System/sps.sub`, call `SPS_Init()` in the `USER INIT` fold and `SPS_LoopCall()` in the `USER PLC` fold so that the submit interpreter runs the EKI server.

## Automatic External loopback

1. Wire loopback connections from output to input as shown in the [wiring diagram](diagrams/ROS_AutoExtLoopback.drawio.png).
2. Provide 24 V power to the interface. The diagram shows an external supply; the controller can also supply 24 V internally.
3. In the iiQWorks.Sim **Configuration > IO Mapping Editor**:
   - Map `$IN[1009]`–`$IN[1013]` to Digital Input Output Board (DIOB) input bits 0–4 in `TxPDO process data mapping.Digital input state`.
   - Map `$OUT[1009]`–`$OUT[1013]` to DIOB output bits 0–4 in `RxPDO process data mapping.Digital output command`.
   - Select **Variables > Automatic Extern > Inputs** and **KRC > Digital Inputs**, and map the signals as shown in the wiring diagram.
   - Check the [input](diagrams/InputMapping.png), [output](diagrams/OutputMapping.png), and [Automatic External](diagrams/AutoExtMapping.png) mappings against the screenshots.

   Alternatively, import [`DIOB_IOconfig.pvcmx`](../krc_setup/iiqka_os2/Config/DIOB_IOconfig.pvcmx) as a partial fieldbus configuration. This replaces existing I/O configurations. Delete the **KUKA Digital IO Board (DIOB)** from **Kuka System Bus (SYS-X48)**, then right-click the bus and select **Export/Import > Import Partial Project**.

Deploy the project, connect the controller to the external control computer, and select `EXT` on the SmartHMI to use the EKI wrapper.
