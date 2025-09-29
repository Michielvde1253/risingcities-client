package net.bigpoint.cityrama.view.storageBook
{
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.constants.quest.ClickTaskNotificationConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.menu.MainMenuPopedUpProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.model.storage.StorageProxy;
   import net.bigpoint.cityrama.model.storage.StorageSideMenuProxy;
   import net.bigpoint.cityrama.view.storageBook.ui.components.StorageItemRenderer;
   import net.bigpoint.cityrama.view.storageBook.ui.components.StoragePopup;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   import spark.components.List;
   import spark.events.IndexChangeEvent;
   
   public class StoragePopupMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "StoragePopupMediator";
      
      private static const UI_MEDIATOR_NAME:String;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "StoragePopupMediator";
         if(_loc2_)
         {
            UI_MEDIATOR_NAME = UserInterfaceInfoLayerMediator.NAME + NAME;
         }
      }
      
      private var _storageProxy:StorageProxy;
      
      private var _sideMenuProxy:StorageSideMenuProxy;
      
      private var _mainMenuPopedUpProxy:MainMenuPopedUpProxy;
      
      private var _lineContainer:Group;
      
      private var _featureProxy:FeatureProxy;
      
      public function StoragePopupMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
            if(!(_loc4_ && _loc3_))
            {
               this._mainMenuPopedUpProxy = facade.retrieveProxy(MainMenuPopedUpProxy.NAME) as MainMenuPopedUpProxy;
               if(!(_loc4_ && Boolean(this)))
               {
                  this.setupListeners();
                  if(_loc3_)
                  {
                  }
                  addr89:
                  this.handleAddedToStage();
               }
               §§goto(addr91);
            }
            this._storageProxy = facade.retrieveProxy(StorageProxy.NAME) as StorageProxy;
            if(_loc4_)
            {
            }
            §§goto(addr91);
         }
         this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(_loc3_)
         {
            this._sideMenuProxy = facade.retrieveProxy(StorageSideMenuProxy.NAME) as StorageSideMenuProxy;
            if(_loc3_)
            {
               §§goto(addr89);
            }
         }
         addr91:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.onRegister();
            if(!(_loc1_ && _loc1_))
            {
               sendNotification(ClickTaskNotificationConstants.STORAGE);
            }
         }
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._mainMenuPopedUpProxy.activePoppupConnectedWithMainMenu = NAME;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr70);
         }
         §§push(this.component);
         if(!(_loc1_ && _loc2_))
         {
            §§pop().addEventListener(Event.CLOSE,this.handleClose);
            if(!_loc1_)
            {
               §§push(this.component);
            }
            §§goto(addr70);
         }
         §§pop().itemList.addEventListener(StorageItemRenderer.REBUY_GOOD,this.onRebuyClicked);
         addr70:
      }
      
      private function onRebuyClicked(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:List = param1.currentTarget as List;
         var _loc3_:GoodObjectVo = _loc2_.selectedItems[0].goodObjectVo;
         if(!(_loc5_ && Boolean(param1)))
         {
            facade.sendNotification(ApplicationNotificationConstants.OPEN_GOOD_PURCHASE,{"goodConfigId":_loc3_.config.id});
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               §§goto(addr77);
            }
            §§pop().itemList.removeEventListener(StorageItemRenderer.REBUY_GOOD,this.onRebuyClicked);
            if(!(_loc3_ && _loc2_))
            {
               facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.getMediatorName());
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr77);
            }
         }
         this._mainMenuPopedUpProxy.activePoppupConnectedWithMainMenu = null;
         addr77:
         if(!_loc3_)
         {
            §§push(this.component);
         }
      }
      
      private function handleAddedToStage(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._sideMenuProxy)
            {
               if(_loc2_ || _loc3_)
               {
                  §§push(this.component);
                  if(_loc2_ || _loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        addr96:
                        §§push(this.component);
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                        addr128:
                        §§pop().sideMenuComponent.selectedIndex = 0;
                        addr127:
                        if(_loc2_ || _loc3_)
                        {
                           addr137:
                           this.handleSubMenuIndexChange();
                        }
                     }
                  }
                  §§push(§§pop().sideMenuComponent);
                  if(!_loc3_)
                  {
                     addr108:
                     if(§§pop().selectedIndex == -1)
                     {
                        if(_loc2_ || Boolean(param1))
                        {
                           addr125:
                           §§goto(addr127);
                           §§push(this.component);
                        }
                        §§goto(addr137);
                     }
                  }
                  §§goto(addr128);
               }
            }
            §§goto(addr139);
         }
         §§push(this.component);
         if(_loc2_)
         {
            §§push(§§pop().sideMenuComponent);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr128);
                  }
               }
               §§goto(addr139);
            }
            §§goto(addr85);
         }
         §§push(§§pop().sideMenuComponent);
         if(!_loc3_)
         {
            §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleSubMenuIndexChange);
            if(!_loc3_)
            {
               §§push(this.component);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop().sideMenuComponent);
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr108);
               }
               §§goto(addr96);
            }
            §§goto(addr125);
         }
         addr85:
         §§pop().dataProvider = this._sideMenuProxy.entries;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr96);
         }
         addr139:
      }
      
      private function handleSubMenuIndexChange(param1:IndexChangeEvent = null) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = null;
         if(!_loc4_)
         {
            this.killGuiInfolayer();
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
            }
         }
         §§push(this.component);
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            var _loc3_:* = §§pop().sideMenuComponent.selectedItem.type;
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(ServerTagConstants.GOOD_CONSTRUCTION);
               if(_loc5_)
               {
                  if(§§pop() === _loc3_)
                  {
                     if(_loc5_ || Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.GOOD_NORMAL);
                     if(_loc4_)
                     {
                     }
                     addr227:
                     if(§§pop() === _loc3_)
                     {
                        if(!_loc4_)
                        {
                           §§push(2);
                           if(_loc5_ || Boolean(param1))
                           {
                              addr239:
                           }
                        }
                     }
                     else
                     {
                        addr242:
                        if(ServerImprovementConstants.IMPROVEMENT !== _loc3_)
                        {
                           §§push(4);
                        }
                     }
                  }
                  §§goto(addr257);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     addr252:
                  }
                  §§goto(addr257);
               }
               if(§§pop() === _loc3_)
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(1);
                     if(_loc4_ && Boolean(this))
                     {
                        §§goto(addr239);
                     }
                  }
                  §§goto(addr257);
               }
               else
               {
                  §§push(ServerTagConstants.GOOD_SPECIAL);
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr227);
                  }
                  §§goto(addr242);
               }
            }
            §§push(0);
            if(!(_loc5_ || Boolean(_loc3_)))
            {
               §§goto(addr252);
            }
            §§goto(addr257);
         }
         §§pop().itemList.ensureIndexIsVisible(0);
         if(!_loc4_)
         {
            §§goto(addr328);
         }
         addr257:
         switch(§§pop())
         {
            case 0:
               §§push(LocaUtils.getString("rcl.booklayer.storage","rcl.booklayer.storage.flavortext_STORAGE_CONSTRUCTION_MATERIALS"));
               if(_loc5_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     _loc2_ = §§pop();
                     if(!_loc5_)
                     {
                        addr75:
                     }
                     addr261:
                     this.createGuiInfolayer();
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     §§push(this.component);
                     if(_loc5_)
                     {
                        §§pop().itemList.dataProvider = this._storageProxy.getStorageData(this.component.sideMenuComponent.selectedItem.type);
                        if(_loc5_)
                        {
                        }
                        addr328:
                        this.component.itemList.invalidateProperties();
                        break;
                     }
                  }
                  else
                  {
                     addr126:
                     _loc2_ = §§pop();
                     if(_loc5_)
                     {
                        addr144:
                        §§goto(addr261);
                        addr129:
                     }
                  }
                  addr312:
                  §§push(this.component);
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr328);
               }
               else
               {
                  addr141:
                  _loc2_ = §§pop();
                  addr140:
                  if(_loc5_)
                  {
                     §§goto(addr144);
                  }
               }
               addr270:
               §§push(this.component);
               if(_loc5_ || Boolean(this))
               {
                  §§pop().flavorText.text = _loc2_;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr261);
                  }
                  §§goto(addr312);
               }
               §§goto(addr328);
            case 1:
               §§push(LocaUtils.getString("rcl.booklayer.storage","rcl.booklayer.storage.flavortext_STORAGE_GOODS"));
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§goto(addr75);
                     }
                     break;
                  }
                  addr96:
                  _loc2_ = §§pop();
                  if(_loc5_ || Boolean(this))
                  {
                  }
                  break;
                  §§goto(addr261);
               }
               else
               {
                  addr118:
                  §§push(§§pop());
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr126);
                  }
                  else
                  {
                     §§goto(addr140);
                  }
               }
               §§goto(addr270);
            case 2:
               §§push(LocaUtils.getString("rcl.booklayer.storage","rcl.booklayer.storage.flavortext_STORAGE_SPECIAL"));
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(!(_loc5_ || Boolean(_loc2_)))
                  {
                     §§goto(addr140);
                  }
                  §§goto(addr270);
               }
               §§goto(addr96);
            case 3:
               if(this._featureProxy.improvementFeatureUnlocked)
               {
                  if(_loc5_)
                  {
                     §§push(LocaUtils.getString("rcl.booklayer.storage","rcl.booklayer.storage.flavortext_STORAGE_HIP"));
                     if(!_loc4_)
                     {
                        §§goto(addr118);
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr129);
               }
               else
               {
                  §§push(LocaUtils.getString("rcl.booklayer.storage","rcl.booklayer.storage.flavortext_STORAGE_HIP.locked",[this._featureProxy.improvementFeatureUnlockLevel]));
                  if(_loc5_)
                  {
                     §§goto(addr140);
                  }
               }
               §§goto(addr141);
            default:
               §§goto(addr261);
         }
      }
      
      private function createGuiInfolayer() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:Vector.<UiInfolayerAlignmentLine> = new Vector.<UiInfolayerAlignmentLine>(0);
         if(!(_loc5_ && _loc2_))
         {
            this._lineContainer = new Group();
            if(!(_loc5_ && Boolean(this)))
            {
               this._lineContainer.percentHeight = 100;
               if(_loc4_)
               {
               }
               addr61:
               var _loc2_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
               if(!_loc5_)
               {
                  _loc2_.setProperties(590,180,78,UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM,0);
                  if(_loc4_ || _loc3_)
                  {
                     _loc1_.push(_loc2_);
                     if(_loc4_ || Boolean(_loc1_))
                     {
                     }
                  }
                  this._lineContainer.addElement(_loc2_);
               }
               var _loc3_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  _loc3_.setProperties(590,230,78,UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP,1);
                  if(_loc4_)
                  {
                     _loc1_.push(_loc3_);
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        this._lineContainer.addElement(_loc3_);
                        if(_loc5_)
                        {
                        }
                     }
                  }
                  facade.removeMediator(UI_MEDIATOR_NAME);
                  if(!_loc5_)
                  {
                     facade.registerMediator(new UserInterfaceInfoLayerMediator(_loc1_,this));
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr192:
                     this.component.addEventListener(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,this.component_SHOW_UI_INFOLAYERHandler);
                     addr195:
                     return;
                     addr188:
                     addr190:
                  }
               }
               §§push(this.component);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§pop().addEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
                     if(!_loc5_)
                     {
                        §§goto(addr188);
                     }
                     §§goto(addr195);
                  }
                  §§goto(addr192);
               }
               §§goto(addr190);
            }
         }
         this._lineContainer.percentWidth = 100;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            this.component.addElement(this._lineContainer);
         }
         §§goto(addr61);
      }
      
      private function killGuiInfolayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._lineContainer != null)
            {
               if(!_loc2_)
               {
                  §§push(this.component);
                  if(!_loc2_)
                  {
                     §§pop().removeElement(this._lineContainer);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr69);
                  }
                  §§goto(addr53);
               }
            }
         }
         this._lineContainer = null;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_)
            {
               addr53:
               §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
               if(_loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
                  if(!_loc2_)
                  {
                     addr64:
                     §§push(this.component);
                     §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                  }
                  §§goto(addr69);
               }
               §§pop().removeEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
               addr69:
               return;
            }
         }
         §§goto(addr64);
      }
      
      private function component_HIDE_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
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
         if(_loc4_ || Boolean(param1))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_)
            {
               if(param1.callerType == UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT)
               {
                  if(_loc5_)
                  {
                  }
               }
               else
               {
                  sendNotification(ApplicationNotificationConstants.SHOW_GOOD_IN_UI_INFOLAYER,{
                     "cid":_loc2_,
                     "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
                     "pt":_loc3_
                  },NAME);
               }
               §§goto(addr95);
            }
         }
         sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
            "cid":_loc2_,
            "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
            "pt":_loc3_
         },NAME);
         if(_loc4_)
         {
         }
         addr95:
      }
      
      override public function getMediatorName() : String
      {
         return super.mediatorName;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.STORAGE_SIDE_ENTRIES_AVAILABLE,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && _loc3_))
         {
            §§push(ApplicationNotificationConstants.STORAGE_SIDE_ENTRIES_AVAILABLE);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr96);
            }
            addr96:
            §§push(_loc2_);
            if(!(_loc3_ && Boolean(param1)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§push(0);
                     if(!(_loc4_ || Boolean(param1)))
                     {
                        addr105:
                     }
                  }
                  §§goto(addr110);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr110:
            switch(§§pop())
            {
               case 0:
                  this.handleAddedToStage();
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  break;
               case 1:
                  this.handleSubMenuIndexChange();
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     break;
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr105);
         }
         §§goto(addr110);
      }
      
      public function get component() : StoragePopup
      {
         return super.viewComponent as StoragePopup;
      }
   }
}

