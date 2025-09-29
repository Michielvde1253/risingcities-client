package net.bigpoint.cityrama.controller.applicationStartup.prepCommands
{
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandApplicationModes;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandClientServerCommunication;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandMenu;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandMisc;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandPlayfield;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandPopups;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandQuestsystem;
   import net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller.ControllerPrepCommandServerClientCommunication;
   import org.puremvc.as3.patterns.command.MacroCommand;
   
   public class ControllerPrepMacroCommand extends MacroCommand
   {
      public function ControllerPrepMacroCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override protected function initializeMacroCommand() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            addSubCommand(ControllerPrepCommandApplicationModes);
            if(!_loc1_)
            {
               addSubCommand(ControllerPrepCommandServerClientCommunication);
               if(!_loc1_)
               {
                  addSubCommand(ControllerPrepCommandClientServerCommunication);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addSubCommand(ControllerPrepCommandMenu);
                     if(_loc2_)
                     {
                        addSubCommand(ControllerPrepCommandQuestsystem);
                        if(_loc2_)
                        {
                        }
                        addr75:
                        addSubCommand(ControllerPrepCommandMisc);
                     }
                  }
                  §§goto(addr78);
               }
               §§goto(addr70);
            }
         }
         addSubCommand(ControllerPrepCommandPlayfield);
         if(!(_loc1_ && Boolean(this)))
         {
            addr70:
            addSubCommand(ControllerPrepCommandPopups);
            if(!_loc1_)
            {
               §§goto(addr75);
            }
            §§goto(addr78);
         }
         addr78:
      }
   }
}

