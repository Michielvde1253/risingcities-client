package net.bigpoint.cityrama.controller.applicationModes.move
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveRollOutForMoveCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveRollOutForMoveCommand()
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(!_loc3_)
         {
            §§push(_loc2_.rollOutObject);
            if(_loc4_)
            {
               §§push(§§pop() is BillboardObject);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(_loc2_.rollOutObject);
                        if(!_loc3_)
                        {
                           §§pop().invalidateHighlightManager(ApplicationModeProxy.MODE_NORMAL,false);
                           if(_loc4_ || Boolean(this))
                           {
                           }
                        }
                     }
                     §§goto(addr97);
                  }
                  else
                  {
                     §§push(_loc2_.rollOutObject);
                  }
               }
               §§goto(addr79);
            }
            addr79:
            if(§§pop())
            {
               if(_loc4_)
               {
               }
            }
            addr97:
            return;
            §§push(§§pop() is IPlaneObject);
         }
         TweenMax.to((_loc2_.rollOutObject as IPlaneObject).container,0,{"colorTransform":{
            "tint":255,
            "tintAmount":0
         }});
         §§goto(addr97);
      }
   }
}

