package net.bigpoint.cityrama.view.boosterpackstore
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.BoosterpackDataGrid;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BoosterpackListMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "BoosterpackListMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         NAME = "BoosterpackListMediator";
      }
      
      private var _component:BoosterpackDataGrid;
      
      private var _data:Vector.<BoosterpackVo>;
      
      private var _featureProxy:FeatureProxy;
      
      public function BoosterpackListMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super(NAME,param1);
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
            }
            §§goto(addr26);
         }
         this.prepareProxies();
         addr26:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.onRemove();
            if(_loc2_)
            {
            }
            addr64:
            §§push(this._component);
            if(_loc2_)
            {
               addr75:
               §§push(§§pop());
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!_loc1_)
                  {
                     if(§§pop())
                     {
                        addr138:
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc2_ || _loc1_)
                           {
                              addr103:
                              §§push(this.container);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§push(§§pop().contentGroup);
                                 if(_loc1_)
                                 {
                                 }
                              }
                              §§goto(addr148);
                           }
                           addr131:
                           §§push(this._component);
                        }
                        if(§§pop())
                        {
                           if(!(_loc1_ && _loc2_))
                           {
                              addr146:
                              addr148:
                              §§pop().contentGroup.removeElement(this._component);
                              return;
                              §§push(this.container);
                           }
                        }
                        §§goto(addr148);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr138);
               }
               §§pop();
               if(_loc2_)
               {
                  §§goto(addr131);
               }
               §§goto(addr146);
            }
            §§goto(addr138);
            §§push(§§pop().parent == this.container.contentGroup);
         }
         §§push(this._component);
         if(_loc2_ || _loc2_)
         {
            §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
            if(_loc2_)
            {
               §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               if(_loc2_)
               {
                  §§push(this._component);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                  }
               }
               §§goto(addr131);
            }
            §§pop().removeEventListener(§§pop(),this.component_ITEM_OVERHandler);
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr64);
            }
            §§goto(addr103);
         }
         §§goto(addr75);
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(_loc4_)
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr75);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
            "pt":_loc3_,
            "type":UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT_BOOSTER
         },NAME);
         addr75:
      }
      
      private function component_ITEM_OVERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         }
      }
      
      private function setInitialValues() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._component);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     this._component = new BoosterpackDataGrid();
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr150:
                     §§push(this._component);
                     if(_loc1_ || _loc1_)
                     {
                     }
                     addr179:
                     §§pop().addEventListener(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this.component_ITEM_OVERHandler);
                     addr182:
                     return;
                     addr177:
                  }
                  addr68:
                  §§push(this._component);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§pop().locked(this._featureProxy.boosterPackFeatureUnlockLevel);
                     if(!_loc2_)
                     {
                        addr90:
                        this.container.contentGroup.addElement(this._component);
                        if(_loc1_ || _loc1_)
                        {
                        }
                        §§goto(addr182);
                     }
                     addr175:
                     §§goto(addr177);
                     §§push(this._component);
                  }
               }
               §§push(this._component);
               if(_loc1_ || _loc1_)
               {
                  §§pop().data = this._data;
                  if(_loc1_)
                  {
                     if(!this._featureProxy.boosterPackFeatureUnlocked)
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr68);
                        }
                        §§goto(addr175);
                     }
                     §§goto(addr90);
                  }
                  §§goto(addr150);
               }
            }
            §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               if(_loc1_)
               {
                  §§goto(addr175);
               }
               §§goto(addr150);
            }
            §§goto(addr179);
         }
         if(facade.hasMediator(UserInterfaceInfoLayerMediator.NAME + NAME))
         {
            if(!_loc2_)
            {
               facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + NAME);
               if(_loc2_)
               {
               }
            }
            §§goto(addr150);
         }
         facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.uiInfolayerAlignmentLine,this._component.uiInfolayerAlignmentLine2],this));
         if(_loc2_ && _loc1_)
         {
         }
         §§goto(addr150);
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 is Vector.<BoosterpackVo>)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._data = param1 as Vector.<BoosterpackVo>;
                  if(_loc2_)
                  {
                  }
               }
               this.setInitialValues();
            }
         }
      }
      
      override public function getMediatorName() : String
      {
         return BoosterpackListMediator.NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
   }
}

