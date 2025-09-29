package net.bigpoint.cityrama.controller.applicationModes.move
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldInteractiveRollOverForMoveCommand extends SimpleCommand
   {
      public function PlayfieldInteractiveRollOverForMoveCommand()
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
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(_loc3_)
         {
            §§push(_loc2_.rollOverObject);
            if(!_loc4_)
            {
               §§push(§§pop() is BillboardObject);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(_loc2_.rollOverObject);
                        if(_loc3_)
                        {
                           if((§§pop() as BillboardObject).billboardObjectVo.configPlayfieldItemVo.moveable)
                           {
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(_loc2_.rollOverObject);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr92:
                                 §§push(_loc2_.rollOverObject);
                              }
                           }
                        }
                        §§pop().invalidateHighlightManager(ApplicationModeProxy.MODE_MOVE);
                        if(!_loc3_)
                        {
                           addr109:
                           TweenMax.to((_loc2_.rollOverObject as IPlaneObject).container,0,{"colorTransform":{
                              "tint":255,
                              "tintAmount":0.5
                           }});
                        }
                     }
                     §§goto(addr124);
                  }
                  else
                  {
                     §§push(_loc2_.rollOverObject);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(§§pop() is IPlaneObject);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr92);
                  }
               }
               §§goto(addr124);
            }
            if((§§pop() as IPlaneObject).objectVo.configPlayfieldItemVo.moveable)
            {
               if(_loc3_)
               {
                  §§goto(addr109);
               }
            }
            §§goto(addr124);
         }
         addr124:
      }
   }
}

