package net.bigpoint.cityrama.controller.preloaderStartup
{
   import org.puremvc.as3.patterns.command.MacroCommand;
   
   public class PreloaderStartupCommand extends MacroCommand
   {
      public function PreloaderStartupCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function initializeMacroCommand() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            addSubCommand(PreloaderViewPrepCommand);
            if(_loc1_ || Boolean(this))
            {
               addSubCommand(PreloaderModelPrepCommand);
               if(_loc2_ && _loc2_)
               {
               }
            }
            addSubCommand(PreloaderControllerPrepCommand);
         }
      }
   }
}

