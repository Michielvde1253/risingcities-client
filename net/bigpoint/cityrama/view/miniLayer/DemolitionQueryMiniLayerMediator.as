package net.bigpoint.cityrama.view.miniLayer
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class DemolitionQueryMiniLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "DemolitionQueryMiniLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "DemolitionQueryMiniLayerMediator";
      }
      
      private var _billboardObject:BillboardObject;
      
      public function DemolitionQueryMiniLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.onRegister();
            if(_loc1_)
            {
               this.addListener();
            }
         }
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               addr58:
               §§push(this.component);
               if(_loc1_)
               {
                  §§push(QueryMiniLayer.CONFIRM_CLICKED);
                  if(_loc1_)
                  {
                     §§pop().addEventListener(§§pop(),this.onConfirmDemolition);
                     §§goto(addr78);
                  }
                  §§goto(addr75);
               }
            }
            addr73:
            addr75:
            §§pop().addEventListener(§§pop(),this.handleClose);
            addr78:
            if(!_loc2_)
            {
               addr71:
               §§push(this.component);
            }
            return;
            §§push(QueryMiniLayer.DENY_CLICKED);
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§push(QueryMiniLayer.ACCEPT_CLICKED);
            if(!_loc2_)
            {
               §§pop().addEventListener(§§pop(),this.handleClose);
               if(!_loc2_)
               {
                  §§goto(addr58);
               }
               §§goto(addr71);
            }
            §§goto(addr75);
         }
         §§goto(addr73);
      }
      
      private function onConfirmDemolition(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            param1.stopPropagation();
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(this._billboardObject);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop().billboardObjectVo);
                  if(_loc3_ || Boolean(param1))
                  {
                     §§pop().userInteractionLocked = true;
                     if(!_loc2_)
                     {
                        §§push(this._billboardObject);
                        if(_loc2_)
                        {
                        }
                        addr82:
                        §§pop().billboardObjectVo.informationFloaterPhase = this._billboardObject.billboardObjectVo.configPlayfieldItemVo.destructionPhases[0];
                        §§goto(addr81);
                     }
                  }
                  addr58:
                  if(§§pop().configPlayfieldItemVo.destructionPhases.length > 0)
                  {
                     if(_loc3_)
                     {
                        §§push(this._billboardObject);
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr81);
                        }
                        addr81:
                        if(_loc3_ || Boolean(this))
                        {
                           addr97:
                           sendNotification(ApplicationNotificationConstants.SHOW_FLOATER_ON_DESTROY,this._billboardObject);
                           if(_loc2_)
                           {
                           }
                        }
                        else
                        {
                           addr133:
                        }
                        §§goto(addr145);
                     }
                     §§goto(addr97);
                  }
                  else
                  {
                     §§push(this._billboardObject);
                  }
                  if(§§pop() is DecorationFieldObject)
                  {
                     if(_loc3_)
                     {
                     }
                     addr145:
                     this.handleClose();
                     return;
                  }
                  sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_DELETE,this._billboardObject.billboardObjectVo.buildingDTO.id);
                  if(!_loc2_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr81);
               }
               §§push(§§pop().billboardObjectVo);
               if(_loc3_)
               {
                  §§goto(addr58);
               }
               §§goto(addr82);
            }
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_DECORATION_DELETE,DecorationFieldObjectVo(this._billboardObject.billboardObjectVo).decorationVo.id);
            if(!_loc2_)
            {
               §§goto(addr133);
            }
         }
         §§goto(addr82);
      }
      
      private function handleClose(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(param1)
            {
               if(!_loc3_)
               {
                  param1.stopPropagation();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr41);
               }
            }
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         addr41:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.removeListener();
            if(_loc1_ || _loc2_)
            {
               super.onRemove();
            }
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(!(_loc2_ && _loc1_))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.component);
                  if(_loc2_)
                  {
                  }
                  addr85:
                  §§pop().removeEventListener(QueryMiniLayer.DENY_CLICKED,this.handleClose);
                  addr83:
               }
               §§goto(addr88);
            }
            §§push(QueryMiniLayer.ACCEPT_CLICKED);
            if(!_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.handleClose);
               if(_loc1_)
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§push(QueryMiniLayer.CONFIRM_CLICKED);
                     if(_loc1_ || _loc1_)
                     {
                        §§pop().removeEventListener(§§pop(),this.onConfirmDemolition);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr83);
               }
               addr88:
               return;
            }
         }
         §§goto(addr85);
         §§push(this.component);
      }
      
      public function get component() : QueryMiniLayer
      {
         return super.viewComponent as QueryMiniLayer;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(param1 is BillboardObject)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._billboardObject = BillboardObject(param1);
                  if(!_loc3_)
                  {
                     this._billboardObject.billboardObjectVo.userInteractionLocked = false;
                     if(_loc3_)
                     {
                     }
                  }
                  this.setLayerData();
               }
            }
         }
      }
      
      private function setLayerData() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:QueryMiniLayerVo = null;
         var _loc1_:Boolean = this._billboardObject.billboardObjectVo.configPlayfieldItemVo.destroyable;
         §§push(LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.title"));
         if(_loc5_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!_loc4_)
         {
            if(!_loc1_)
            {
               _loc2_ = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_ACCEPT);
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc2_.layerText = LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.flavour.indestructible");
                  if(_loc5_ || _loc3_)
                  {
                  }
               }
               _loc2_.acceptBtnLabel = LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.button.indestructible.capital");
            }
            §§goto(addr135);
         }
         _loc2_ = new QueryMiniLayerVo(QueryMiniLayerVo.LAYER_TYPE_QUERY);
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc2_.layerText = LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.flavour.improvements");
            if(!_loc4_)
            {
               _loc2_.confirmBtnLabel = LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.buttonOk");
               if(!(_loc4_ && _loc3_))
               {
                  _loc2_.denyBtnLabel = LocaUtils.getString("rcl.miniLayer.demolition","rcl.miniLayer.demolition.buttonAbort");
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr135);
                  }
               }
            }
            §§goto(addr145);
         }
         addr135:
         _loc2_.title = _loc3_;
         if(_loc5_ || _loc1_)
         {
            addr145:
            this.component.data = _loc2_;
         }
      }
   }
}

