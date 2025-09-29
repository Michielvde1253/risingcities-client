package net.bigpoint.cityrama.controller.external
{
   import com.greensock.TweenMax;
   import flash.system.Capabilities;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CheckPlayerVersionCommand extends SimpleCommand
   {
      public function CheckPlayerVersionCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:String = Capabilities.version;
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:Array = _loc3_[0].split(" ");
         var _loc5_:Number = parseInt(_loc4_[1]);
         var _loc6_:Number = parseInt(_loc3_[1]);
         if(!_loc8_)
         {
            §§push(_loc5_);
            if(_loc7_)
            {
               §§push(11);
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc8_ && Boolean(this))
                     {
                     }
                     addr91:
                     TweenMax.delayedCall(5,sendNotification,[MiniLayerConstants.OPEN_MINI_FLASH_PLAYER_UPDATE_PROMOTION]);
                  }
                  §§goto(addr98);
               }
               §§goto(addr80);
            }
            addr79:
            addr80:
            if(§§pop() >= §§pop())
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  return;
               }
            }
            else
            {
               §§goto(addr91);
            }
            addr98:
            return;
            §§push(7);
         }
         §§goto(addr79);
         §§push(_loc6_);
      }
   }
}

