package net.bigpoint.cityrama.controller.applicationModes.destroy
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveRollOutForDestroyCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveRollOutForDestroyCommand()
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(!_loc4_)
         {
            §§push(_loc2_.rollOutObject);
            if(!_loc4_)
            {
               §§push(§§pop() is BillboardObject);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§push(_loc2_.rollOutObject);
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr96);
                  }
                  else
                  {
                     §§push(_loc2_.rollOutObject);
                  }
                  §§push(§§pop() is IPlaneObject);
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr96);
            }
            §§pop().invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL,false);
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr96);
         }
         TweenMax.to((_loc2_.rollOutObject as IPlaneObject).container,0,{"colorTransform":{
            "tint":0,
            "tintAmount":0
         }});
         addr96:
      }
   }
}

