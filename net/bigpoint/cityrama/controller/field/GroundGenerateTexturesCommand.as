package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GroundGenerateTexturesCommand extends SimpleCommand
   {
      public function GroundGenerateTexturesCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:PlaneObject = PlaneObject(param1.getBody());
         if(!_loc4_)
         {
            _loc2_.redraw();
         }
      }
   }
}

