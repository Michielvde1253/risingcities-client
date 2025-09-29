package net.bigpoint.cityrama.controller.applicationStartup.prepCommands.controller
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowTreasauryItemInUiInfolayerCommand extends SimpleCommand
   {
      public function ShowTreasauryItemInUiInfolayerCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc2_:Point = Point(param1.getBody().pt);
         var _loc3_:uint = uint(param1.getBody().lineId);
         var _loc4_:String = param1.getBody().type;
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(LocaUtils);
            §§push("rcl.guiinfolayer.treasury");
            §§push("rcl.guiinfolayer.treasury.");
            if(!_loc9_)
            {
               §§push(§§pop() + _loc4_);
               if(_loc8_)
               {
               }
               addr63:
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(!(_loc9_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc8_)
                  {
                     _loc5_ = §§pop();
                     if(_loc8_ || Boolean(param1))
                     {
                     }
                     var _loc7_:SimpleTextUiInfolayerContentVo = new SimpleTextUiInfolayerContentVo(_loc3_,_loc2_,_loc5_,_loc6_);
                     _loc7_.width = 300;
                     §§goto(addr98);
                  }
                  §§goto(addr97);
               }
               addr97:
               _loc6_ = §§pop();
               addr98:
               if(_loc8_ || Boolean(param1))
               {
                  sendNotification(ApplicationNotificationConstants.SHOW_UI_INFOLAYER,_loc7_,param1.getType());
               }
               return;
               §§push(§§pop());
            }
            §§goto(addr63);
            §§push(§§pop() + ".flavor");
         }
         §§push(LocaUtils);
         §§push("rcl.guiinfolayer.treasury");
         §§push("rcl.guiinfolayer.treasury.");
         if(_loc8_)
         {
            §§push(§§pop() + _loc4_);
            if(_loc9_)
            {
            }
            addr93:
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(_loc8_)
            {
               §§goto(addr63);
            }
            §§goto(addr97);
         }
         §§goto(addr93);
         §§push(§§pop() + ".name.capital");
      }
   }
}

