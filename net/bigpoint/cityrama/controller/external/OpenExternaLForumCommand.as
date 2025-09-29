package net.bigpoint.cityrama.controller.external
{
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import mx.controls.Alert;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenExternaLForumCommand extends SimpleCommand implements ICommand
   {
      public function OpenExternaLForumCommand()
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
         var note:INotification;
         var flashvarProxy:FlashVarsProxy;
         var request:URLRequest;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§pop().§§slot[3] = null;
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§newactivation());
               if(_loc4_)
               {
               }
               §§goto(addr51);
            }
            addr50:
            addr51:
            §§pop().§§slot[2] = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
            try
            {
               addr59:
               request = new URLRequest(flashvarProxy.forumURL);
               if(_loc5_)
               {
                  navigateToURL(request,"_blank");
               }
            }
            catch(e:Error)
            {
               if(!_loc4_)
               {
                  Alert.show("PHP CALL","error only website");
               }
            }
            return;
            §§push(§§newactivation());
         }
         §§pop().§§slot[1] = param1;
         if(!_loc4_)
         {
            §§goto(addr50);
         }
         §§goto(addr59);
      }
   }
}

