package net.bigpoint.cityrama.view.architectBook
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import mx.collections.ArrayCollection;
   import mx.events.FlexEvent;
   import mx.events.ItemClickEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.architecturalBook.BlueprintGroupConstants;
   import net.bigpoint.cityrama.model.architecturalBook.SideMenuProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.SideMenueArchCategoryVO;
   import net.bigpoint.cityrama.model.featureScreens.FeatureScreenProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.architectBook.ui.components.*;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   import spark.events.IndexChangeEvent;
   
   public class ArchitectBookMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ArchitectBookMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "ArchitectBookMediator";
         if(_loc1_)
         {
         }
         §§goto(addr31);
      }
      
      private static const UI_INFOLAYER_MEDIATOR_NAME:String = UserInterfaceInfoLayerMediator.NAME + NAME;
      
      addr31:
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _soundProxy:SoundProxy;
      
      private var _architecturalBookProxy:ArchitecturalBookProxy;
      
      private var _sideMenuProxy:SideMenuProxy;
      
      private var _serverStorageProxy:ServerStorageProxy;
      
      private var _currentViewStack:Array;
      
      private var _gridTemplate:ArchitectTemplateDataGrid;
      
      private var _templateDict:Dictionary;
      
      private var _openCategoryIndex:int = -1;
      
      private var _openItemIndex:int = -1;
      
      private var _lineContainer:Group;
      
      public function ArchitectBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1,param2);
         }
      }
      
      private static function findOutType(param1:*) : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(param1 is ArchitectTemplate_Residential);
            if(!(_loc2_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc3_ || param1)
                  {
                     §§push(BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL);
                     if(_loc3_)
                     {
                        return §§pop();
                     }
                  }
                  else
                  {
                     addr104:
                     §§push(param1 is ArchitectTemplate_SecurityBuilding);
                     if(_loc3_)
                     {
                        addr109:
                        addr146:
                        §§push(§§pop());
                        if(!(_loc2_ && _loc2_))
                        {
                           addr117:
                           if(!§§pop())
                           {
                              if(_loc3_ || param1)
                              {
                                 §§pop();
                                 if(!_loc2_)
                                 {
                                    §§push(param1 is ArchitectTemplate_SecurityDevice);
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    addr257:
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    §§goto(addr263);
                                 }
                                 addr205:
                                 §§push(BlueprintGroupConstants.BLUEPRINT_GROUNDS);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr214);
                                 }
                                 else
                                 {
                                    §§goto(addr262);
                                 }
                              }
                              §§goto(addr177);
                           }
                           §§push(§§pop());
                        }
                        if(!§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                           §§goto(addr177);
                        }
                        addr157:
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(BlueprintGroupConstants.BLUEPRINT_SPECIAL);
                              if(_loc2_)
                              {
                                 addr214:
                                 return §§pop();
                              }
                              §§goto(addr164);
                           }
                        }
                        else
                        {
                           §§goto(addr172);
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr247);
                        }
                     }
                     else
                     {
                        §§goto(addr257);
                        §§push(param1 is ArchitectTemplate_Production);
                     }
                     §§goto(addr257);
                  }
                  return §§pop();
               }
               addr260:
               addr262:
               return §§pop();
               §§push(BlueprintGroupConstants.BLUEPRINT_PRODUCTION);
            }
            §§pop();
            if(!_loc2_)
            {
               §§push(param1 is ArchitectTemplate_Special);
               if(_loc3_)
               {
                  §§goto(addr157);
               }
               §§goto(addr177);
            }
            addr172:
            §§push(param1 is ArchitectTemplate_Decoration);
            if(_loc3_)
            {
               addr177:
               if(§§pop())
               {
                  if(_loc3_ || param1)
                  {
                     §§push(BlueprintGroupConstants.BLUEPRINT_DECORATION);
                     if(_loc3_)
                     {
                        return §§pop();
                     }
                  }
                  else
                  {
                     addr247:
                     §§push(BlueprintGroupConstants.BLUEPRINT_POWERPLANT);
                     if(_loc3_)
                     {
                     }
                  }
               }
               else
               {
                  §§push(param1 is ArchitectTemplate_Ground);
                  if(!_loc2_)
                  {
                     §§goto(addr202);
                  }
                  §§goto(addr257);
               }
               §§goto(addr262);
            }
            addr202:
            if(§§pop())
            {
               if(_loc3_)
               {
                  §§goto(addr205);
               }
            }
            else
            {
               §§push(param1 is ArchitectTemplate_Powerplant);
               if(_loc2_ && param1)
               {
               }
            }
            addr263:
            return "";
         }
         §§push(param1 is ArchitectTemplate_Commercial);
         if(!_loc2_)
         {
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§push(BlueprintGroupConstants.BLUEPRINT_SHOP);
                  if(_loc3_ || _loc3_)
                  {
                     return §§pop();
                  }
                  addr164:
                  return §§pop();
               }
               §§goto(addr205);
            }
            else
            {
               §§push(param1 is ArchitectTemplate_Academy);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(!§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr177);
                     }
                     addr90:
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr104);
                              }
                              §§goto(addr260);
                           }
                        }
                        §§goto(addr109);
                     }
                     §§goto(addr146);
                  }
                  §§goto(addr117);
               }
               §§goto(addr257);
            }
            §§goto(addr262);
         }
         §§pop();
         if(_loc3_)
         {
            §§push(param1 is ArchitectTemplate_MysteryBuilding);
            if(!_loc2_)
            {
               §§goto(addr90);
            }
            §§goto(addr104);
         }
         §§goto(addr260);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr27);
         }
         this.prepareProxies();
         addr27:
      }
      
      public function init(param1:String = "", param2:Number = -1) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this._currentViewStack = [];
            if(!_loc3_)
            {
               §§push(this._gridTemplate);
               if(_loc4_)
               {
                  if(!§§pop())
                  {
                     addr90:
                     if(_loc4_ || Boolean(this))
                     {
                        this._gridTemplate = new ArchitectTemplateDataGrid();
                        if(_loc4_ || Boolean(param2))
                        {
                           §§push(this._gridTemplate);
                        }
                     }
                     this.pushTemplate(this._gridTemplate);
                     if(_loc4_ || Boolean(param2))
                     {
                     }
                  }
                  addr60:
                  facade.removeMediator(UI_INFOLAYER_MEDIATOR_NAME);
                  if(!(_loc3_ && _loc3_))
                  {
                     addr70:
                     this.removeListener();
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        this.createGuiInfolayer();
                        if(_loc4_)
                        {
                           §§goto(addr90);
                        }
                     }
                     this.setArchitectData(param1,param2);
                  }
               }
               §§pop().addEventListener(ItemClickEvent.ITEM_CLICK,this.handleShowDetailInfo);
               if(_loc4_)
               {
                  §§goto(addr60);
               }
               §§goto(addr70);
            }
            this.setupListeners();
            if(!_loc3_)
            {
               §§goto(addr70);
            }
         }
      }
      
      public function removeRelevantListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.removeListener();
         }
      }
      
      private function setArchitectData(param1:String, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(param1);
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop() == null);
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr66:
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(this._architecturalBookProxy);
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           §§goto(addr116);
                        }
                        §§push(§§pop().getCategoryByConfigId(param2));
                        if(_loc3_ || Boolean(param2))
                        {
                           §§goto(addr108);
                        }
                        addr116:
                        §§push(§§pop().viewedArchitectureCategory);
                        if(_loc3_ || Boolean(param1))
                        {
                           addr108:
                           §§push(§§pop());
                           if(_loc3_)
                           {
                              param1 = §§pop();
                              if(_loc3_)
                              {
                              }
                              addr97:
                              §§push(this._architecturalBookProxy);
                           }
                           §§push(§§pop());
                        }
                        param1 = §§pop();
                        if(_loc3_)
                        {
                           this._openItemIndex = this._architecturalBookProxy.getItemIndexByCatAndConfigId(param1,param2);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr139);
                        }
                        this._openCategoryIndex = this._sideMenuProxy.getIndexByType(param1);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr139);
                     }
                     this.handleAddedToStage(null);
                     addr139:
                     return;
                  }
                  if(param2 != -1)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr97);
                     }
                  }
                  §§goto(addr116);
               }
               §§pop();
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr116);
            }
            addr57:
            §§goto(addr66);
            §§push(§§pop() == "");
         }
         §§push(param1);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr57);
         }
         §§goto(addr108);
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this._architecturalBookProxy = facade.retrieveProxy(ArchitecturalBookProxy.NAME) as ArchitecturalBookProxy;
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr53);
         }
         this._sideMenuProxy = facade.retrieveProxy(SideMenuProxy.NAME) as SideMenuProxy;
         if(_loc2_)
         {
            addr53:
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(!_loc1_)
            {
               addr70:
               this._gameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
               if(!(_loc1_ && Boolean(this)))
               {
                  this._serverStorageProxy = ServerStorageProxy(facade.retrieveProxy(ServerStorageProxy.NAME));
               }
            }
            return;
         }
         §§goto(addr70);
      }
      
      private function get templateDict() : Dictionary
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(this._templateDict == null)
            {
               if(_loc2_ || _loc2_)
               {
                  this._templateDict = new Dictionary(true);
               }
            }
         }
         return this._templateDict;
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.component);
            if(_loc1_ || _loc1_)
            {
               addr74:
               §§push(PaperPopupWindow.BACK);
               if(!_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.handleBack);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                     }
                     addr72:
                     §§push(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER);
                  }
               }
               §§pop().addEventListener(§§pop(),this.component_SHOW_UI_INFOLAYERHandler);
            }
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr72);
                  §§push(this.component);
               }
            }
            §§goto(addr74);
         }
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(!_loc1_)
            {
               addr61:
               §§push(PaperPopupWindow.BACK);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§pop().removeEventListener(§§pop(),this.handleBack);
                  if(_loc2_)
                  {
                  }
                  addr71:
                  §§push(this.component);
               }
               §§pop().removeEventListener(§§pop(),this.component_HIDE_UI_INFOLAYERHandler);
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr71);
               }
               §§goto(addr78);
            }
            §§goto(addr75);
         }
         §§push(this.component);
         if(!_loc1_)
         {
            §§push(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER);
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr61);
            }
            §§goto(addr75);
         }
         addr75:
         §§pop().removeEventListener(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,this.component_SHOW_UI_INFOLAYERHandler);
         addr78:
      }
      
      private function handleAddedToStage(param1:Event = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Array = null;
         if(_loc3_)
         {
            if(this._sideMenuProxy)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  §§push(this.component);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(this.component);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(§§pop().sideMenuComponent);
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_ || Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              addr72:
                              §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleSubMenuIndexChange);
                              if(_loc4_ && Boolean(_loc2_))
                              {
                              }
                              §§goto(addr176);
                           }
                           addr94:
                           §§pop().sideMenuComponent.addEventListener("CloseDetailView_Event",this.handleSideMenuBack);
                           §§goto(addr93);
                        }
                        §§push(this.component);
                        if(_loc3_ || _loc3_)
                        {
                        }
                        addr93:
                        if(_loc4_ && _loc3_)
                        {
                        }
                        addr176:
                        return;
                     }
                  }
                  §§push(§§pop().sideMenuComponent);
                  if(!_loc4_)
                  {
                     §§goto(addr72);
                  }
                  §§goto(addr94);
               }
               _loc2_ = this.findGroupsWithNewItems();
               if(_loc3_)
               {
                  this._sideMenuProxy.addNewIconAt(_loc2_);
                  if(_loc3_)
                  {
                     §§push(this.component);
                     if(!_loc4_)
                     {
                        §§push(§§pop().sideMenuComponent);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§pop().dataProvider = this._sideMenuProxy.currentEntries;
                           if(_loc4_)
                           {
                           }
                        }
                        addr162:
                        §§pop().selectedIndex = this._openCategoryIndex;
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           addr172:
                           this.handleSubMenuIndexChange();
                        }
                     }
                     addr161:
                     §§goto(addr162);
                     §§push(§§pop().sideMenuComponent);
                  }
                  §§push(this.component);
                  if(_loc3_)
                  {
                     §§push(§§pop().sideMenuComponent);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        if(§§pop().selectedIndex == -1)
                        {
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr172);
                     }
                     §§goto(addr162);
                  }
               }
               §§goto(addr161);
               §§push(this.component);
            }
            this.createGuiInfolayer();
            §§goto(addr72);
         }
         §§goto(addr94);
         §§push(this.component);
      }
      
      private function createGuiInfolayer() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:Vector.<UiInfolayerAlignmentLine> = new Vector.<UiInfolayerAlignmentLine>(0);
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            this._lineContainer = new Group();
            if(!(_loc5_ && _loc2_))
            {
               this._lineContainer.percentHeight = 100;
               if(_loc4_)
               {
               }
               §§goto(addr56);
            }
            §§goto(addr51);
         }
         this._lineContainer.percentWidth = 100;
         if(!_loc5_)
         {
            addr51:
            this.component.addElement(this._lineContainer);
            §§goto(addr56);
         }
         addr56:
         var _loc2_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc4_)
         {
            _loc2_.setProperties(590,95,78,UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM,0);
            if(_loc4_ || _loc3_)
            {
               _loc1_.push(_loc2_);
               if(_loc4_)
               {
               }
            }
            §§goto(addr93);
         }
         this._lineContainer.addElement(_loc2_);
         addr93:
         var _loc3_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc4_ || Boolean(this))
         {
            _loc3_.setProperties(590,250,78,UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP,1);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               _loc1_.push(_loc3_);
               if(_loc4_)
               {
               }
            }
            this._lineContainer.addElement(_loc3_);
            if(_loc4_ || Boolean(_loc3_))
            {
               facade.registerMediator(new UserInterfaceInfoLayerMediator(_loc1_,this));
            }
         }
      }
      
      private function destroyGuiInfolayer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
            if(!(_loc2_ && _loc2_))
            {
               facade.removeMediator(UI_INFOLAYER_MEDIATOR_NAME);
               if(!_loc2_)
               {
                  §§push(this._lineContainer == null);
                  if(_loc1_)
                  {
                     §§push(!§§pop());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              if(_loc1_)
                              {
                              }
                           }
                        }
                        addr79:
                        if(§§pop())
                        {
                           if(_loc1_ || Boolean(this))
                           {
                              this.component.removeElement(this._lineContainer);
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr97);
                        }
                     }
                  }
                  addr78:
                  §§goto(addr79);
                  §§push(!§§pop());
               }
               §§push(this._lineContainer.parent == null);
               if(_loc1_)
               {
                  §§goto(addr78);
               }
               §§goto(addr79);
            }
         }
         this._lineContainer = null;
         addr97:
      }
      
      private function component_HIDE_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function component_SHOW_UI_INFOLAYERHandler(param1:UIInfolayerDispatcherEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.cid);
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Point = param1.target.localToGlobal(new Point());
         if(!(_loc5_ && Boolean(this)))
         {
            _loc3_.x += param1.target.width / 2;
            if(_loc4_ || Boolean(_loc3_))
            {
            }
            §§goto(addr85);
         }
         sendNotification(ApplicationNotificationConstants.SHOW_ITEM_IN_UI_INFOLAYER,{
            "type":param1.callerType,
            "cid":_loc2_,
            "lineId":UserInterfaceInfoLayerMediator.LINE_AUTO_SELECT,
            "pt":_loc3_
         },NAME);
         addr85:
      }
      
      private function findGroupsWithNewItems() : Array
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:* = null;
         var _loc1_:* = "";
         var _loc3_:int = 0;
         var _loc4_:* = this._sideMenuProxy.getAllTypes();
         for each(_loc3_ in _loc4_)
         {
            §§push(_loc3_);
            if(_loc6_ || Boolean(_loc2_))
            {
               _loc2_ = §§pop();
               if(_loc5_ && Boolean(_loc3_))
               {
                  continue;
               }
               §§push(_loc1_);
               if(_loc6_)
               {
                  §§push(§§pop() + this.groupHasNewItems(_loc2_));
               }
            }
            _loc1_ = §§pop();
         }
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§goto(addr107);
         }
         §§push(_loc1_);
         if(_loc6_ || Boolean(this))
         {
            §§push(§§pop().substr(0,_loc1_.length - 1));
            if(_loc6_)
            {
               _loc1_ = §§pop();
               §§goto(addr106);
            }
         }
         addr107:
         §§push(_loc1_);
         if(_loc6_)
         {
            if(§§pop().length > 0)
            {
               if(_loc6_)
               {
               }
            }
            addr106:
            §§push(_loc1_);
         }
         return §§pop().split("|");
      }
      
      private function groupHasNewItems(param1:String) : String
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:BlueprintVo = null;
         var _loc2_:ArrayCollection = this._architecturalBookProxy.getBlueprintsByGroup(param1);
         for each(_loc3_ in _loc2_)
         {
            if(!_loc7_)
            {
               if(_loc3_)
               {
                  if(_loc6_)
                  {
                     if(_loc3_.isItemNew)
                     {
                        if(_loc6_)
                        {
                           return param1 + "|";
                        }
                     }
                  }
               }
            }
         }
         return "";
      }
      
      private function handleSubMenuIndexChange(param1:IndexChangeEvent = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = null;
         do
         {
            if(this._currentViewStack.length > 1)
            {
               continue;
            }
            if(_loc3_ || Boolean(this))
            {
               this._soundProxy.playButtonClick();
               if(!_loc4_)
               {
                  if(this.component.sideMenuComponent.selectedItem)
                  {
                     if(_loc3_)
                     {
                        §§push(SideMenueArchCategoryVO(this.component.sideMenuComponent.selectedItem).type);
                        if(!_loc4_)
                        {
                           §§push(§§pop());
                        }
                        _loc2_ = §§pop();
                        if(_loc4_)
                        {
                        }
                     }
                     addr156:
                     §§push(this._gridTemplate);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().itemList.invalidateProperties();
                        §§goto(addr208);
                     }
                     §§pop().flavorText.text = ResourceManager.getInstance().getString(String("rcl.booklayer.architect"),"rcl.booklayer.architect.flavortext_" + _loc2_);
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                     addr208:
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this._gridTemplate);
                     }
                     this.checkSubMenuOpen(_loc2_);
                     return;
                     addr128:
                  }
                  addr201:
                  this.createGuiInfolayer();
                  if(_loc4_)
                  {
                  }
                  §§goto(addr208);
               }
               this._architecturalBookProxy.viewedArchitectureCategory = _loc2_;
               if(!(_loc4_ && Boolean(param1)))
               {
                  break;
               }
               §§goto(addr156);
            }
            §§push(this._gridTemplate);
            if(!_loc4_)
            {
               §§pop().itemList.addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleGridUpdateComplete);
               if(_loc3_)
               {
                  §§goto(addr156);
               }
               §§goto(addr201);
            }
            §§goto(addr156);
         }
         while(this.popTemplate(), _loc3_ || Boolean(_loc2_));
         
         §§push(this._gridTemplate);
         if(_loc3_ || Boolean(param1))
         {
            §§pop().itemList.dataProvider = this._architecturalBookProxy.getBlueprintsByGroup(_loc2_);
            if(!_loc4_)
            {
               this.checkForItemToOpen();
               if(_loc3_ || Boolean(this))
               {
                  if(this._openItemIndex == -1)
                  {
                     if(!_loc4_)
                     {
                        §§push(this._gridTemplate);
                        if(!_loc4_)
                        {
                           §§pop().itemList.ensureIndexIsVisible(0);
                           if(!(_loc3_ || _loc3_))
                           {
                              §§goto(addr144);
                           }
                        }
                     }
                  }
                  else
                  {
                     §§push(this._gridTemplate);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr156);
               }
               §§goto(addr128);
            }
            §§goto(addr208);
         }
         §§pop().itemList.ensureIndexIsVisible(this._openItemIndex);
         if(_loc3_)
         {
            §§goto(addr144);
         }
         §§goto(addr208);
      }
      
      private function handleGridUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._gridTemplate);
            if(!(_loc3_ && _loc3_))
            {
               §§pop().itemList.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleGridUpdateComplete);
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr53);
         }
         addr53:
         §§pop().itemList.ensureIndexIsVisible(this._openItemIndex);
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr64);
         }
         addr64:
         this._openItemIndex = -1;
         this._gridTemplate;
      }
      
      private function checkForItemToOpen() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueprintVo = null;
         if(_loc2_)
         {
            if(this._openItemIndex != -1)
            {
               if(_loc3_)
               {
               }
               addr42:
               _loc1_ = this._gridTemplate.itemList.dataProvider.getItemAt(this._openItemIndex) as BlueprintVo;
               addr40:
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(_loc1_)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr150:
                     this.addViewEventListener(_loc1_);
                  }
               }
               if(_loc1_.isItemNew)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     this._serverStorageProxy.addPlayfieldItemConfigIdViewed(_loc1_.configObj.id);
                     if(_loc2_ || Boolean(this))
                     {
                        facade.sendNotification(ApplicationNotificationConstants.UI_ATTENTION_MARK_PLAYFIELD_ITEM_VIEWED);
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.isItemNew = false;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr150);
                  }
               }
               this._gridTemplate.itemList.selectedIndex = this._openItemIndex;
               if(!(_loc3_ && _loc2_))
               {
                  this.pushTemplateByGroupName(SideMenueArchCategoryVO(this.component.sideMenuComponent.selectedItem).type,_loc1_);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr150);
                  }
               }
            }
            §§goto(addr153);
         }
         §§push(this._gridTemplate);
         if(_loc2_ || Boolean(_loc1_))
         {
            if(§§pop().itemList.dataProvider.getItemAt(this._openItemIndex) != null)
            {
               §§goto(addr40);
            }
            addr153:
            return;
         }
         §§goto(addr42);
      }
      
      private function handleSideMenuBack(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this._currentViewStack.length > 1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr30);
         }
         this.popTemplate();
         addr30:
      }
      
      private function handleBack(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.popTemplate();
         }
      }
      
      private function handleClose() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            sendNotification(ApplicationNotificationConstants.INGAME_STORE_CLOSE_REQUEST);
         }
      }
      
      private function addViewEventListener(param1:BlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this._currentViewStack);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop().length > 1)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr97:
                  §§push(this._currentViewStack);
                  if(!_loc3_)
                  {
                     §§push(this._currentViewStack);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        addr259:
                        §§push(§§pop().length - 1);
                        if(_loc2_ || Boolean(this))
                        {
                           addr119:
                           §§pop()[§§pop()].addEventListener("buildNow",this.handleBuildNow);
                           if(_loc2_ || Boolean(param1))
                           {
                              §§push(this._currentViewStack);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(this._currentViewStack);
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    addr156:
                                    §§push(§§pop().length - 1);
                                    if(!_loc3_)
                                    {
                                       §§pop()[§§pop()].center.centerItem.addEventListener("permissionFeatureClick",this.handleFeatureClick);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(this._currentViewStack);
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                       addr291:
                                       this.updateBlueprintVoinTemplate(param1);
                                    }
                                    addr279:
                                    §§pop()[§§pop()].addEventListener("securitygradeFeatureClick",this.handleFeatureClick);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr291);
                                    }
                                 }
                                 addr250:
                                 §§push(§§pop().length - 1);
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                                 §§goto(addr279);
                              }
                           }
                           addr273:
                           §§push(this._currentViewStack);
                        }
                        §§pop()[§§pop()].addEventListener("residentFeatureClick",this.handleFeatureClick);
                        if(_loc2_)
                        {
                           §§goto(addr273);
                        }
                     }
                     addr216:
                     §§push(§§pop().length - 1);
                     if(_loc2_ || Boolean(param1))
                     {
                        addr225:
                        §§pop()[§§pop()].addEventListener("restrictionFeatureClick",this.handleFeatureClick);
                        if(_loc2_ || _loc3_)
                        {
                           §§push(this._currentViewStack);
                           if(_loc2_ || Boolean(param1))
                           {
                              §§push(this._currentViewStack);
                              if(!_loc3_)
                              {
                                 §§goto(addr250);
                              }
                              addr277:
                              §§goto(addr279);
                              §§push(§§pop().length - 1);
                           }
                        }
                        §§goto(addr291);
                     }
                     §§goto(addr259);
                  }
                  §§push(this._currentViewStack);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§push(§§pop().length - 1);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop()[§§pop()].addEventListener("effectFeatureClick",this.handleFeatureClick);
                        if(!_loc3_)
                        {
                           §§push(this._currentViewStack);
                           if(_loc2_)
                           {
                              §§push(this._currentViewStack);
                              if(_loc2_ || _loc3_)
                              {
                              }
                              §§goto(addr277);
                           }
                        }
                     }
                     §§goto(addr259);
                  }
                  §§goto(addr216);
               }
               §§goto(addr294);
            }
            addr275:
            §§goto(addr277);
            §§push(this._currentViewStack);
         }
         §§push(this._currentViewStack);
         if(_loc2_)
         {
            §§push(this._currentViewStack);
            if(!_loc3_)
            {
               §§push(§§pop().length - 1);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop()[§§pop()].addEventListener("left",this.handleLeftClick);
                  if(_loc2_ || Boolean(param1))
                  {
                     §§push(this._currentViewStack);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this._currentViewStack);
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(§§pop().length - 1);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§pop()[§§pop()].addEventListener("right",this.handleRightClick);
                              if(!_loc3_)
                              {
                                 §§goto(addr97);
                              }
                              addr294:
                              return;
                           }
                           §§goto(addr119);
                        }
                        §§goto(addr156);
                     }
                     §§goto(addr97);
                  }
                  §§goto(addr291);
               }
               §§goto(addr225);
            }
            §§goto(addr216);
         }
         §§goto(addr275);
      }
      
      private function handleShowDetailInfo(param1:ItemClickEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(param1.item == null)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            var _loc2_:SoundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(_loc4_)
            {
               _loc2_.playButtonClick();
               if(_loc4_)
               {
                  if(BlueprintVo(param1.item).isItemNew)
                  {
                     if(_loc4_)
                     {
                        this._serverStorageProxy.addPlayfieldItemConfigIdViewed(BlueprintVo(param1.item).configObj.id);
                        if(!(_loc3_ && _loc3_))
                        {
                           BlueprintVo(param1.item).isItemNew = false;
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr128);
                  }
                  this.pushTemplateByGroupName(SideMenueArchCategoryVO(this.component.sideMenuComponent.selectedItem).type,param1.target.data);
                  §§goto(addr97);
               }
            }
            facade.sendNotification(ApplicationNotificationConstants.UI_ATTENTION_MARK_PLAYFIELD_ITEM_VIEWED);
            if(!(_loc3_ && Boolean(param1)))
            {
               addr97:
               if(!(_loc3_ && _loc3_))
               {
                  this.addViewEventListener(param1.target.data);
               }
               §§goto(addr128);
            }
            addr128:
            return;
         }
      }
      
      private function getPossibleTemplateClass(param1:String, param2:BlueprintVo, param3:Boolean = false) : Class
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc4_:Class = null;
         var _loc5_:* = null;
         var _loc6_:Number = NaN;
         var _loc7_:* = false;
         var _loc8_:* = false;
         var _loc9_:* = false;
         var _loc10_:* = false;
         §§push(param1);
         loop0:
         while(true)
         {
            var _loc11_:* = §§pop();
            if(!_loc14_)
            {
               §§push(BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL);
               if(_loc15_)
               {
                  §§push(_loc11_);
                  if(_loc15_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc15_ || Boolean(param1)))
                        {
                           addr775:
                           §§push(4);
                           if(!_loc15_)
                           {
                              addr812:
                           }
                        }
                     }
                     else
                     {
                        §§push(BlueprintGroupConstants.BLUEPRINT_PRODUCTION);
                        if(_loc15_)
                        {
                           §§push(_loc11_);
                           if(!(_loc14_ && param3))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc14_ && Boolean(param2)))
                                 {
                                    §§push(1);
                                    if(!_loc15_)
                                    {
                                       addr804:
                                    }
                                 }
                                 else
                                 {
                                    addr794:
                                    §§push(5);
                                    if(_loc15_)
                                    {
                                       §§goto(addr804);
                                    }
                                    else
                                    {
                                       §§goto(addr812);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(BlueprintGroupConstants.BLUEPRINT_SHOP);
                                 if(_loc15_)
                                 {
                                 }
                                 addr807:
                                 if(§§pop() === _loc11_)
                                 {
                                    addr809:
                                    §§push(6);
                                    if(_loc15_)
                                    {
                                       §§goto(addr812);
                                    }
                                 }
                                 else
                                 {
                                    §§push(7);
                                 }
                              }
                           }
                           addr719:
                           if(§§pop() === §§pop())
                           {
                              if(!_loc14_)
                              {
                                 §§push(2);
                                 if(_loc14_ && Boolean(param1))
                                 {
                                    §§goto(addr804);
                                 }
                                 else
                                 {
                                    addr730:
                                 }
                              }
                              else
                              {
                                 §§goto(addr775);
                              }
                           }
                           else
                           {
                              §§push(BlueprintGroupConstants.BLUEPRINT_POWERPLANT);
                              if(_loc15_ || Boolean(param2))
                              {
                                 §§push(_loc11_);
                                 if(_loc14_ && param3)
                                 {
                                 }
                                 addr791:
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc14_)
                                    {
                                       §§goto(addr794);
                                    }
                                 }
                                 else
                                 {
                                    §§push(BlueprintGroupConstants.BLUEPRINT_SPECIAL);
                                 }
                                 §§goto(addr809);
                              }
                              §§goto(addr807);
                           }
                        }
                        §§push(_loc11_);
                        if(!_loc14_)
                        {
                           §§goto(addr719);
                        }
                     }
                     addr817:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTURAL_DETAIL_RESIDENTIAL_SELECTED);
                           if(!(_loc14_ && Boolean(param2)))
                           {
                              §§push(§§pop());
                              if(_loc14_ && Boolean(param2))
                              {
                                 continue;
                              }
                           }
                           _loc5_ = §§pop();
                           if(!_loc14_)
                           {
                              _loc4_ = ArchitectTemplate_Residential;
                              if(!(_loc14_ && Boolean(param2)))
                              {
                                 break;
                              }
                              break loop0;
                           }
                           break;
                        case 1:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_PRODUCTION_SELECTED);
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              §§push(§§pop());
                           }
                           _loc5_ = §§pop();
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              _loc4_ = ArchitectTemplate_Production;
                              if(!(_loc14_ && Boolean(param2)))
                              {
                                 break;
                              }
                              addr100:
                              _loc4_ = ArchitectTemplate_Commercial;
                              if(!_loc14_)
                              {
                                 break;
                              }
                              addr118:
                              _loc4_ = ArchitectTemplate_Powerplant;
                              if(!(_loc14_ && Boolean(param2)))
                              {
                                 break;
                              }
                              addr136:
                              _loc4_ = ArchitectTemplate_Decoration;
                              if(!_loc14_)
                              {
                                 break;
                              }
                              addr154:
                              _loc4_ = ArchitectTemplate_Ground;
                              if(!_loc14_)
                              {
                                 break;
                              }
                              addr610:
                              §§push(_loc8_);
                              if(_loc15_)
                              {
                                 addr613:
                                 §§push(§§pop());
                                 if(_loc15_ || param3)
                                 {
                                    addr621:
                                    if(§§pop())
                                    {
                                       if(_loc15_ || param3)
                                       {
                                          addr629:
                                          _loc4_ = ArchitectTemplate_SecurityBuilding;
                                       }
                                       addr657:
                                       break;
                                    }
                                    §§push(_loc7_);
                                    if(_loc15_ || Boolean(param1))
                                    {
                                    }
                                    addr649:
                                    if(!§§pop())
                                    {
                                       _loc4_ = ArchitectTemplate_Special;
                                    }
                                    §§goto(addr657);
                                    addr650:
                                    _loc4_ = ArchitectTemplate_MysteryBuilding;
                                    §§goto(addr657);
                                 }
                              }
                              addr641:
                              if(§§pop())
                              {
                                 if(!_loc14_)
                                 {
                                    addr644:
                                    _loc4_ = ArchitectTemplate_Academy;
                                 }
                                 §§goto(addr657);
                              }
                              else
                              {
                                 §§goto(addr649);
                                 §§push(_loc9_);
                              }
                              §§goto(addr650);
                           }
                           addr823:
                           sendNotification(_loc5_);
                           break loop0;
                        case 2:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_SHOP_SELECTED);
                           if(_loc15_)
                           {
                              §§push(§§pop());
                           }
                           _loc5_ = §§pop();
                           §§goto(addr100);
                        case 3:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_POWERPLANT_SELECTED);
                           if(_loc15_ || Boolean(this))
                           {
                              §§push(§§pop());
                           }
                           _loc5_ = §§pop();
                           §§goto(addr118);
                        case 4:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_DECORATION_SELECTED);
                           if(!_loc14_)
                           {
                              §§push(§§pop());
                           }
                           _loc5_ = §§pop();
                           §§goto(addr136);
                        case 5:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTURAL_DETAIL_GROUND_SELECTED);
                           if(_loc15_ || Boolean(param2))
                           {
                              §§push(§§pop());
                           }
                           _loc5_ = §§pop();
                           §§goto(addr154);
                        case 6:
                           §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_SPECIAL_SELECTED);
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              §§push(§§pop());
                              if(!(_loc14_ && Boolean(this)))
                              {
                                 _loc5_ = §§pop();
                                 if(!(_loc14_ && Boolean(this)))
                                 {
                                    §§push(false);
                                    if(_loc15_ || Boolean(param1))
                                    {
                                       _loc7_ = §§pop();
                                       if(_loc15_)
                                       {
                                          §§push(false);
                                          if(!_loc14_)
                                          {
                                             _loc8_ = §§pop();
                                             if(!_loc14_)
                                             {
                                                §§push(false);
                                                if(!(_loc14_ && Boolean(param1)))
                                                {
                                                   _loc9_ = §§pop();
                                                   if(!_loc14_)
                                                   {
                                                      §§push(false);
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                      }
                                                      addr602:
                                                      §§pop();
                                                      if(_loc14_ && Boolean(this))
                                                      {
                                                      }
                                                      §§goto(addr644);
                                                   }
                                                }
                                                _loc10_ = §§pop();
                                                if(_loc15_)
                                                {
                                                   _loc11_ = 0;
                                                   if(!(_loc14_ && Boolean(param1)))
                                                   {
                                                      var _loc12_:* = param2.configObj.tagIds;
                                                      if(!(_loc14_ && Boolean(this)))
                                                      {
                                                         loop1:
                                                         for each(_loc6_ in _loc12_)
                                                         {
                                                            if(!(_loc14_ && Boolean(param2)))
                                                            {
                                                               §§push(ConfigTagDTO(this._gameConfigProxy.config.tags[_loc6_]).tagName);
                                                               loop2:
                                                               while(true)
                                                               {
                                                                  var _loc13_:* = §§pop();
                                                                  if(_loc15_ || Boolean(param1))
                                                                  {
                                                                     §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                                                     if(!(_loc14_ && param3))
                                                                     {
                                                                        §§push(_loc13_);
                                                                        if(_loc15_ || param3)
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc15_)
                                                                              {
                                                                                 §§push(0);
                                                                                 if(_loc14_ && Boolean(param1))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr449:
                                                                                 §§push(2);
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    addr508:
                                                                                 }
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ServerTagConstants.SECURITY_DEVICE);
                                                                              if(_loc15_ || Boolean(param1))
                                                                              {
                                                                                 §§push(_loc13_);
                                                                                 if(!(_loc14_ && Boolean(this)))
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(_loc14_)
                                                                                       {
                                                                                          §§goto(addr449);
                                                                                       }
                                                                                       §§goto(addr508);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(ServerTagConstants.SCHOOL);
                                                                                       if(_loc15_)
                                                                                       {
                                                                                          §§push(_loc13_);
                                                                                          if(_loc15_ || Boolean(this))
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(!(_loc14_ && param3))
                                                                                    {
                                                                                       §§goto(addr449);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr492:
                                                                                       §§push(4);
                                                                                       if(_loc14_ && param3)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr508);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(ServerTagConstants.BUILDING);
                                                                                    if(_loc15_ || param3)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr503:
                                                                              if(§§pop() === _loc13_)
                                                                              {
                                                                                 addr505:
                                                                                 §§push(5);
                                                                                 if(!_loc14_)
                                                                                 {
                                                                                    §§goto(addr508);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(6);
                                                                              }
                                                                           }
                                                                           addr513:
                                                                           switch(§§pop())
                                                                           {
                                                                              case 0:
                                                                                 §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_FIREDEPARTMENT_SELECTED);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                    §§push(§§pop());
                                                                                    if(_loc15_)
                                                                                    {
                                                                                       _loc5_ = §§pop();
                                                                                       if(!(_loc15_ || Boolean(param1)))
                                                                                       {
                                                                                          break loop2;
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr333:
                                                                                       §§push(§§pop());
                                                                                       if(!(_loc15_ || Boolean(this)))
                                                                                       {
                                                                                          continue;
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 _loc5_ = §§pop();
                                                                                 if(!(_loc14_ && param3))
                                                                                 {
                                                                                    break loop2;
                                                                                 }
                                                                                 continue loop1;
                                                                              case 1:
                                                                                 §§push(true);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                    _loc10_ = §§pop();
                                                                                    if(_loc14_ && Boolean(param1))
                                                                                    {
                                                                                       continue loop1;
                                                                                    }
                                                                                 }
                                                                                 addr300:
                                                                                 _loc7_ = §§pop();
                                                                                 if(_loc14_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 continue loop1;
                                                                              case 2:
                                                                                 §§push(true);
                                                                                 if(_loc14_ && Boolean(param2))
                                                                                 {
                                                                                    addr319:
                                                                                    _loc9_ = §§pop();
                                                                                    if(!(_loc14_ && Boolean(param2)))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    break loop2;
                                                                                 }
                                                                                 §§goto(addr300);
                                                                                 break;
                                                                              case 3:
                                                                                 §§push(true);
                                                                                 if(!(_loc15_ || Boolean(param2)))
                                                                                 {
                                                                                    §§goto(addr319);
                                                                                    break;
                                                                                 }
                                                                                 _loc8_ = §§pop();
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    break loop2;
                                                                                 }
                                                                                 continue loop1;
                                                                              case 4:
                                                                                 §§goto(addr319);
                                                                                 §§push(true);
                                                                              case 5:
                                                                                 §§push(VirtualTaskNotificationInterest.ARCHITECTURAL_BOOK_CINEMA_SELECTED);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                    §§goto(addr333);
                                                                                    break;
                                                                                 }
                                                                                 continue;
                                                                              default:
                                                                                 continue loop1;
                                                                           }
                                                                           continue loop1;
                                                                        }
                                                                        addr489:
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc15_)
                                                                           {
                                                                              §§goto(addr492);
                                                                           }
                                                                           §§goto(addr513);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr503);
                                                                           §§push(ServerTagConstants.CINEMA);
                                                                        }
                                                                        §§goto(addr505);
                                                                     }
                                                                     §§push(_loc13_);
                                                                     if(!_loc14_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(!(_loc14_ && param3))
                                                                           {
                                                                              §§push(3);
                                                                              if(_loc14_)
                                                                              {
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr492);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerTagConstants.MYSTERY);
                                                                           if(_loc15_)
                                                                           {
                                                                              §§push(_loc13_);
                                                                              if(_loc14_ && Boolean(this))
                                                                              {
                                                                              }
                                                                           }
                                                                           §§goto(addr503);
                                                                        }
                                                                        §§goto(addr513);
                                                                     }
                                                                     §§goto(addr489);
                                                                  }
                                                                  §§push(1);
                                                                  if(!_loc15_)
                                                                  {
                                                                     §§goto(addr508);
                                                                  }
                                                                  §§goto(addr513);
                                                               }
                                                            }
                                                         }
                                                         addr515:
                                                      }
                                                      while(true)
                                                      {
                                                         §§goto(addr515);
                                                      }
                                                   }
                                                   if(!_loc14_)
                                                   {
                                                      §§push(_loc10_);
                                                      if(_loc15_ || Boolean(param2))
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc14_)
                                                         {
                                                            §§push(§§pop());
                                                            if(!_loc14_)
                                                            {
                                                               addr562:
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc14_)
                                                                  {
                                                                     §§pop();
                                                                     if(_loc14_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr593:
                                                                  §§push(§§pop());
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc15_)
                                                                  {
                                                                     §§goto(addr644);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(_loc10_);
                                                                  if(_loc15_ || Boolean(param2))
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc14_ && param3)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr593);
                                                               }
                                                               §§goto(addr657);
                                                            }
                                                            if(§§pop())
                                                            {
                                                               if(_loc14_ && Boolean(this))
                                                               {
                                                               }
                                                               §§goto(addr613);
                                                            }
                                                         }
                                                         §§goto(addr602);
                                                      }
                                                      §§goto(addr621);
                                                   }
                                                   §§push(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_HYDRANT_SELECTED);
                                                   if(!_loc14_)
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                }
                                             }
                                             §§push(_loc8_);
                                             if(_loc15_ || Boolean(param1))
                                             {
                                                §§push(!§§pop());
                                                if(_loc14_ && param3)
                                                {
                                                }
                                                §§goto(addr602);
                                             }
                                             §§goto(addr562);
                                          }
                                          §§goto(addr641);
                                       }
                                       §§goto(addr610);
                                    }
                                    §§goto(addr649);
                                 }
                                 §§goto(addr629);
                              }
                           }
                           _loc5_ = §§pop();
                           if(_loc15_)
                           {
                              _loc4_ = ArchitectTemplate_SecurityDevice;
                           }
                           else
                           {
                              §§goto(addr629);
                           }
                           §§goto(addr657);
                     }
                     if(param3)
                     {
                        if(_loc15_)
                        {
                           §§goto(addr823);
                        }
                     }
                     break;
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc15_)
                     {
                        §§push(3);
                        if(_loc15_ || Boolean(this))
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr794);
                     }
                     §§goto(addr812);
                  }
                  else
                  {
                     §§push(BlueprintGroupConstants.BLUEPRINT_DECORATION);
                     if(_loc15_)
                     {
                     }
                     addr788:
                     §§push(_loc11_);
                     if(!_loc14_)
                     {
                        §§goto(addr791);
                     }
                     §§goto(addr807);
                  }
               }
               §§push(_loc11_);
               if(!_loc14_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc14_ && param3))
                     {
                        §§goto(addr775);
                     }
                     else
                     {
                        §§goto(addr794);
                     }
                  }
                  else
                  {
                     §§push(BlueprintGroupConstants.BLUEPRINT_GROUNDS);
                     if(_loc15_ || param3)
                     {
                        §§goto(addr788);
                     }
                     §§goto(addr807);
                  }
                  §§goto(addr817);
               }
               §§goto(addr791);
            }
            §§push(0);
            if(_loc14_ && param3)
            {
               §§goto(addr730);
            }
            §§goto(addr817);
         }
         return _loc4_;
      }
      
      private function pushTemplateByGroupName(param1:String, param2:BlueprintVo) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:Class = this.getPossibleTemplateClass(param1,param2,true);
         if(!(_loc4_ && Boolean(param1)))
         {
            this.templateDict[_loc3_.NAME] = new _loc3_();
            if(_loc5_)
            {
            }
            §§goto(addr51);
         }
         this.pushTemplate(this.templateDict[_loc3_.NAME]);
         addr51:
      }
      
      private function handleBuildNow(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            this._soundProxy.playButtonClick();
         }
         var _loc2_:BlueprintVo = this._currentViewStack[this._currentViewStack.length - 1].data;
         if(!(_loc4_ && Boolean(this)))
         {
            if(!_loc2_.userCanAfford)
            {
               if(_loc3_ || Boolean(this))
               {
                  if(_loc2_.state == BlueprintVo.STATE_BUY_MORE_WITH_RC)
                  {
                     if(!_loc4_)
                     {
                        sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
               }
            }
            else
            {
               this._architecturalBookProxy.blueprintSelected(_loc2_);
            }
            §§goto(addr98);
         }
         addr98:
      }
      
      private function handleLeftClick(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§push(this._gridTemplate);
            if(!_loc5_)
            {
               if(§§pop().itemList.selectedIndex > 0)
               {
                  if(_loc4_)
                  {
                     this._soundProxy.playButtonClick();
                     if(_loc5_ && _loc2_)
                     {
                     }
                  }
                  addr71:
                  this.checkTemplate(this._gridTemplate.itemList.selectedItem as BlueprintVo);
               }
               §§goto(addr79);
            }
            var _loc2_:* = §§pop().itemList;
            var _loc3_:* = _loc2_.selectedIndex - 1;
            §§goto(addr44);
         }
         addr44:
         if(_loc4_ || Boolean(this))
         {
            _loc2_.selectedIndex = _loc3_;
         }
         if(!_loc5_)
         {
            §§goto(addr71);
         }
         addr79:
         this._gridTemplate;
      }
      
      private function handleRightClick(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && _loc2_))
         {
            §§push(this._gridTemplate);
            if(!_loc4_)
            {
               §§goto(addr95);
            }
            var _loc2_:* = §§pop().itemList;
            var _loc3_:* = _loc2_.selectedIndex + 1;
            if(_loc5_ || Boolean(_loc3_))
            {
               _loc2_.selectedIndex = _loc3_;
            }
            if(_loc4_)
            {
            }
            §§goto(addr95);
         }
         this.checkTemplate(this._gridTemplate.itemList.selectedItem as BlueprintVo);
         addr95:
         if(§§pop().itemList.selectedIndex < this._gridTemplate.itemList.dataProvider.length - 1)
         {
            if(!(_loc4_ && _loc3_))
            {
               this._soundProxy.playButtonClick();
               if(!(_loc4_ && _loc3_))
               {
                  §§push(this._gridTemplate);
               }
            }
         }
      }
      
      private function handleFeatureClick(param1:Event) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            param1.stopPropagation();
         }
         var _loc2_:Object = {};
         §§push(ApplicationNotificationConstants.OPEN_FEATURESCREEN);
         if(_loc6_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         var _loc4_:* = param1.type;
         if(_loc6_)
         {
            §§push("permissionFeatureClick");
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop() === _loc4_)
               {
                  if(!_loc6_)
                  {
                     addr168:
                     §§push(1);
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        addr197:
                     }
                  }
               }
               else
               {
                  §§push("effectFeatureClick");
                  if(_loc6_)
                  {
                     if(§§pop() === _loc4_)
                     {
                        if(_loc6_)
                        {
                           §§goto(addr168);
                        }
                     }
                     else
                     {
                        §§push("restrictionFeatureClick");
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           if(§§pop() === _loc4_)
                           {
                              if(!(_loc5_ && _loc3_))
                              {
                                 §§push(2);
                                 if(!_loc5_)
                                 {
                                    §§goto(addr197);
                                 }
                                 else
                                 {
                                    addr218:
                                 }
                              }
                              else
                              {
                                 addr210:
                                 §§push(3);
                                 if(!(_loc5_ && _loc3_))
                                 {
                                    §§goto(addr218);
                                 }
                              }
                           }
                           else
                           {
                              §§push("residentFeatureClick");
                              if(_loc5_ && Boolean(this))
                              {
                              }
                           }
                        }
                        if(§§pop() === _loc4_)
                        {
                           if(_loc6_)
                           {
                              §§goto(addr210);
                           }
                        }
                        else
                        {
                           §§push("securitygradeFeatureClick");
                        }
                     }
                     addr229:
                     §§push(4);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                     }
                  }
               }
               §§goto(addr242);
            }
            if(§§pop() === _loc4_)
            {
               §§goto(addr229);
            }
            else
            {
               §§push(5);
            }
            §§goto(addr242);
         }
         §§push(0);
         if(!(_loc6_ || _loc3_))
         {
            §§goto(addr218);
         }
         addr242:
         switch(§§pop())
         {
            case 0:
               _loc2_.feature = FeatureScreenProxy.FEATURE_PERMISSIONS;
               if(!_loc5_)
               {
                  _loc2_.quest = false;
                  if(!_loc6_)
                  {
                     addr71:
                     _loc2_.quest = false;
                     if(!(_loc5_ && Boolean(this)))
                     {
                        addr81:
                     }
                     break;
                  }
               }
               else
               {
                  addr112:
                  §§push(ApplicationNotificationConstants.OPEN_BIG_FEATURE_OR_CHARACTER_SCREEN);
                  if(_loc6_)
                  {
                     §§push(§§pop());
                  }
                  _loc3_ = §§pop();
                  if(_loc6_ || Boolean(this))
                  {
                     addr132:
                  }
               }
               addr246:
               sendNotification(_loc3_,_loc2_);
               break;
            case 1:
               _loc2_.feature = FeatureScreenProxy.FEATURE_BALANCE;
               if(_loc6_)
               {
                  _loc2_.quest = false;
                  if(!(_loc6_ || Boolean(param1)))
                  {
                     addr89:
                     _loc2_.quest = false;
                     if(_loc5_ && Boolean(this))
                     {
                     }
                  }
               }
               else
               {
                  §§goto(addr81);
               }
               §§goto(addr246);
            case 2:
               _loc2_.feature = FeatureScreenProxy.FEATURE_PERMISSIONS;
               if(_loc6_)
               {
                  §§goto(addr71);
               }
               else
               {
                  addr107:
                  _loc2_.quest = false;
                  if(!_loc5_)
                  {
                     §§goto(addr112);
                  }
               }
               §§goto(addr246);
            case 3:
               _loc2_.feature = FeatureScreenProxy.FEATURE_PERMISSIONS;
               if(_loc6_)
               {
                  §§goto(addr89);
               }
               else
               {
                  §§goto(addr132);
               }
            case 4:
               _loc2_.feature = QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_GRADES;
               if(_loc6_)
               {
                  §§goto(addr107);
               }
               §§goto(addr112);
            default:
               §§goto(addr246);
         }
      }
      
      private function updateBlueprintVoinTemplate(param1:BlueprintVo) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!_loc5_)
         {
            §§push(this._serverStorageProxy);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(param1.configObj);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§push(§§pop().id);
                  if(!_loc5_)
                  {
                     §§push(§§pop().isPlayfieldItemConfigIdViewed(§§pop()));
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr85:
                        if(!§§pop())
                        {
                           addr121:
                           if(_loc4_ || Boolean(param1))
                           {
                              §§push(this._serverStorageProxy);
                           }
                           §§push(this._currentViewStack);
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              addr130:
                              §§push(this._currentViewStack);
                              if(_loc4_)
                              {
                                 addr134:
                                 §§push(§§pop().length - 1);
                                 if(!(_loc5_ && Boolean(_loc2_)))
                                 {
                                    §§pop()[§§pop()].center.scrollRight.visible = true;
                                    if(_loc5_)
                                    {
                                    }
                                    addr182:
                                    §§push(0);
                                    if(_loc4_ || Boolean(_loc3_))
                                    {
                                       _loc2_ = §§pop();
                                       addr200:
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          addr198:
                                          §§push(0);
                                       }
                                       loop0:
                                       while(true)
                                       {
                                          §§push(_loc3_);
                                          if(!(_loc5_ && Boolean(_loc2_)))
                                          {
                                             while(true)
                                             {
                                                if(§§pop() < this._gridTemplate.itemList.dataProvider.length)
                                                {
                                                   §§push(this._gridTemplate);
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                      if(§§pop().itemList.dataProvider[_loc3_] == null)
                                                      {
                                                         if(!_loc5_)
                                                         {
                                                            §§push(_loc3_);
                                                            if(!_loc5_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc5_ && Boolean(_loc3_))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            _loc2_ = §§pop();
                                                            if(!_loc5_)
                                                            {
                                                               §§goto(addr265);
                                                            }
                                                            §§goto(addr431);
                                                         }
                                                         addr275:
                                                         §§push(this._currentViewStack);
                                                         if(_loc4_)
                                                         {
                                                            §§push(this._currentViewStack);
                                                            if(_loc4_)
                                                            {
                                                               §§push(§§pop().length - 1);
                                                               if(!(_loc5_ && Boolean(param1)))
                                                               {
                                                                  §§pop()[§§pop()].center.scrollLeft.visible = false;
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§push(this._currentViewStack);
                                                                     if(_loc4_)
                                                                     {
                                                                        §§push(this._currentViewStack);
                                                                        if(_loc4_ || Boolean(_loc3_))
                                                                        {
                                                                           §§push(§§pop().length - 1);
                                                                           if(_loc4_)
                                                                           {
                                                                              §§pop()[§§pop()].center.scrollRight.visible = false;
                                                                              if(!_loc4_)
                                                                              {
                                                                                 addr403:
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr367:
                                                                              §§pop()[§§pop()].center.scrollRight.visible = false;
                                                                              if(_loc4_)
                                                                              {
                                                                                 §§push(this._currentViewStack);
                                                                                 if(!(_loc5_ && Boolean(_loc2_)))
                                                                                 {
                                                                                    §§push(this._currentViewStack);
                                                                                    if(!(_loc5_ && Boolean(_loc2_)))
                                                                                    {
                                                                                       §§push(§§pop().length - 1);
                                                                                       if(_loc5_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr505);
                                                                                    }
                                                                                    §§goto(addr489);
                                                                                 }
                                                                                 addr416:
                                                                                 §§push(this._currentViewStack);
                                                                                 if(_loc4_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr449);
                                                                              }
                                                                              §§goto(addr470);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr480);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr340:
                                                                     §§push(this._currentViewStack);
                                                                     if(!(_loc5_ && Boolean(param1)))
                                                                     {
                                                                        §§push(this._currentViewStack);
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           §§push(§§pop().length - 1);
                                                                           if(_loc4_ || Boolean(_loc3_))
                                                                           {
                                                                              §§goto(addr367);
                                                                           }
                                                                           addr424:
                                                                           §§pop()[§§pop()].center.scrollRight.visible = true;
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§goto(addr431);
                                                                           }
                                                                        }
                                                                        §§goto(addr449);
                                                                     }
                                                                  }
                                                               }
                                                               §§pop()[§§pop()].center.scrollLeft.visible = true;
                                                               if(_loc4_)
                                                               {
                                                                  §§goto(addr403);
                                                               }
                                                               else
                                                               {
                                                                  addr412:
                                                                  §§push(this._currentViewStack);
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§goto(addr416);
                                                                  }
                                                                  §§goto(addr440);
                                                               }
                                                            }
                                                            §§push(§§pop().length - 1);
                                                            if(_loc4_)
                                                            {
                                                               §§goto(addr424);
                                                            }
                                                            §§goto(addr458);
                                                         }
                                                         §§goto(addr519);
                                                      }
                                                      else
                                                      {
                                                         _loc3_++;
                                                         if(_loc4_)
                                                         {
                                                            continue loop0;
                                                         }
                                                      }
                                                   }
                                                   break;
                                                }
                                                §§goto(addr431);
                                             }
                                             addr406:
                                             if(§§pop().itemList.selectedIndex == 0)
                                             {
                                                if(_loc4_)
                                                {
                                                   §§goto(addr412);
                                                }
                                                §§goto(addr431);
                                             }
                                             else
                                             {
                                                §§push(this._currentViewStack);
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   §§goto(addr480);
                                                }
                                             }
                                             §§goto(addr519);
                                          }
                                          break;
                                       }
                                       if(§§pop() == 1)
                                       {
                                          if(_loc4_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr275);
                                          }
                                          §§goto(addr412);
                                       }
                                       else
                                       {
                                          §§push(this._gridTemplate);
                                          if(!_loc5_)
                                          {
                                             if(§§pop().itemList.selectedIndex == _loc2_ - 1)
                                             {
                                                if(!(_loc5_ && Boolean(this)))
                                                {
                                                   §§goto(addr340);
                                                }
                                                §§goto(addr519);
                                             }
                                             else
                                             {
                                                §§push(this._gridTemplate);
                                             }
                                          }
                                          §§goto(addr406);
                                       }
                                    }
                                    _loc3_ = §§pop();
                                    §§goto(addr200);
                                 }
                                 addr175:
                                 §§pop()[§§pop()].setData(this._architecturalBookProxy.verifiedBlueprintVo);
                                 if(_loc4_)
                                 {
                                    §§goto(addr182);
                                 }
                                 §§goto(addr198);
                              }
                              addr173:
                              §§goto(addr175);
                              §§push(§§pop().length - 1);
                           }
                           §§goto(addr173);
                           §§push(this._currentViewStack);
                        }
                        this._architecturalBookProxy.verifiedBlueprintVo.bluePrintVO = param1;
                        if(!_loc5_)
                        {
                           addr92:
                           §§push(this._currentViewStack);
                           if(_loc4_ || Boolean(_loc3_))
                           {
                              §§push(this._currentViewStack);
                              if(!_loc5_)
                              {
                                 §§push(§§pop().length - 1);
                                 if(!_loc5_)
                                 {
                                    §§pop()[§§pop()].center.scrollLeft.visible = true;
                                    if(_loc4_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr121);
                                    }
                                 }
                                 §§goto(addr175);
                              }
                              §§goto(addr134);
                           }
                           §§goto(addr130);
                        }
                        §§goto(addr198);
                     }
                     §§goto(addr161);
                  }
                  addr61:
                  §§pop().addPlayfieldItemConfigIdViewed(§§pop());
                  if(!_loc5_)
                  {
                     param1.isItemNew = false;
                     if(_loc4_ || Boolean(param1))
                     {
                        facade.sendNotification(ApplicationNotificationConstants.UI_ATTENTION_MARK_PLAYFIELD_ITEM_VIEWED);
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§goto(addr85);
                        }
                     }
                     §§goto(addr198);
                  }
                  §§goto(addr92);
               }
               addr60:
               §§goto(addr61);
               §§push(§§pop().id);
            }
            §§goto(addr60);
            §§push(param1.configObj);
         }
         addr161:
         if(§§pop())
         {
            if(!(_loc5_ && Boolean(param1)))
            {
               §§goto(addr121);
               §§push(this._currentViewStack);
            }
            §§goto(addr182);
         }
         addr431:
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            addr265:
            §§push(_loc2_);
            break loop0;
         }
         §§push(this._currentViewStack);
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            addr440:
            §§push(this._currentViewStack);
            if(!(_loc5_ && Boolean(param1)))
            {
               addr449:
               §§push(§§pop().length - 1);
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr458:
                  §§pop()[§§pop()].center.scrollLeft.visible = false;
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     addr470:
                  }
               }
            }
            else
            {
               addr489:
               §§push(§§pop().length - 1);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  addr505:
                  §§pop()[§§pop()].center.scrollLeft.visible = true;
                  if(_loc4_ || Boolean(param1))
                  {
                     addr519:
                     §§push(this._currentViewStack);
                     §§push(this._currentViewStack);
                  }
               }
            }
            addr523:
            §§pop()[§§pop()].center.scrollRight.visible = true;
         }
         else
         {
            addr480:
            §§push(this._currentViewStack);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§goto(addr489);
            }
         }
         §§goto(addr523);
         §§push(§§pop().length - 1);
         this.fillSubData(this._currentViewStack[this._currentViewStack.length - 1].name,param1);
      }
      
      public function fillSubData(param1:String, param2:BlueprintVo) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
            if(_loc5_)
            {
            }
            var _loc3_:* = param1;
            if(!(_loc4_ && Boolean(param2)))
            {
               §§push(ArchitectTemplate_Ground.NAME);
               if(!_loc4_)
               {
                  §§push(_loc3_);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(0);
                           if(_loc4_)
                           {
                              addr699:
                           }
                        }
                        else
                        {
                           addr672:
                           §§push(2);
                           if(_loc4_ && Boolean(param2))
                           {
                              addr814:
                           }
                        }
                     }
                     else
                     {
                        §§push(ArchitectTemplate_Decoration.NAME);
                        if(_loc5_)
                        {
                           §§push(_loc3_);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc4_ && Boolean(param2)))
                                 {
                                    §§push(1);
                                    if(_loc4_ && Boolean(this))
                                    {
                                       addr718:
                                    }
                                 }
                                 else
                                 {
                                    addr806:
                                    §§push(8);
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr814);
                                    }
                                    else
                                    {
                                       addr853:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ArchitectTemplate_Powerplant.NAME);
                                 if(_loc5_)
                                 {
                                    §§push(_loc3_);
                                    if(_loc5_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc4_ && Boolean(param2)))
                                          {
                                             §§goto(addr672);
                                          }
                                          else
                                          {
                                             §§goto(addr806);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ArchitectTemplate_Commercial.NAME);
                                          if(!(_loc4_ && Boolean(_loc3_)))
                                          {
                                             §§push(_loc3_);
                                             if(!_loc4_)
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc5_)
                                                   {
                                                      §§push(3);
                                                      if(_loc5_)
                                                      {
                                                         §§goto(addr699);
                                                      }
                                                      else
                                                      {
                                                         addr761:
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr825:
                                                      §§push(9);
                                                      if(_loc4_ && Boolean(_loc3_))
                                                      {
                                                         §§goto(addr853);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ArchitectTemplate_Residential.NAME);
                                                   if(_loc4_)
                                                   {
                                                   }
                                                   addr819:
                                                   §§push(_loc3_);
                                                   if(!_loc4_)
                                                   {
                                                      addr822:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc4_)
                                                         {
                                                            §§goto(addr825);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ArchitectTemplate_MysteryBuilding.NAME);
                                                      }
                                                      addr845:
                                                      §§push(10);
                                                      if(_loc5_ || Boolean(this))
                                                      {
                                                         §§goto(addr853);
                                                      }
                                                   }
                                                   if(§§pop() === §§pop())
                                                   {
                                                      §§goto(addr845);
                                                   }
                                                   else
                                                   {
                                                      §§push(11);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                                 addr723:
                                 §§push(_loc3_);
                                 if(_loc4_ && Boolean(param2))
                                 {
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       addr758:
                                       §§push(6);
                                       if(!_loc4_)
                                       {
                                          §§goto(addr761);
                                       }
                                       else
                                       {
                                          §§goto(addr814);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr825);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ArchitectTemplate_SecurityDevice.NAME);
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(_loc3_);
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          addr779:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc5_)
                                             {
                                                §§push(7);
                                                if(!(_loc5_ || Boolean(this)))
                                                {
                                                   §§goto(addr853);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ArchitectTemplate_SecurityBuilding.NAME);
                                             if(!_loc4_)
                                             {
                                                addr795:
                                                §§push(_loc3_);
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr806);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr825);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ArchitectTemplate_Academy.NAME);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr845);
                                       }
                                       §§goto(addr822);
                                    }
                                    §§goto(addr819);
                                 }
                              }
                           }
                        }
                        §§push(_loc3_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§push(4);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr718);
                                 }
                              }
                              else
                              {
                                 §§goto(addr758);
                              }
                              §§goto(addr761);
                           }
                           else
                           {
                              §§push(ArchitectTemplate_Production.NAME);
                              if(_loc5_)
                              {
                                 §§goto(addr723);
                              }
                              §§goto(addr795);
                           }
                        }
                        §§goto(addr779);
                     }
                     §§goto(addr858);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc5_ || Boolean(this)))
                     {
                        §§goto(addr825);
                     }
                  }
                  else
                  {
                     §§push(ArchitectTemplate_Special.NAME);
                     if(_loc5_ || Boolean(param2))
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           §§goto(addr723);
                        }
                        §§goto(addr779);
                     }
                     §§goto(addr795);
                  }
                  §§goto(addr858);
               }
               §§goto(addr819);
               §§push(_loc3_);
            }
            §§push(5);
            if(!_loc5_)
            {
               §§goto(addr814);
            }
            addr858:
            switch(§§pop())
            {
               case 0:
               case 1:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§pop().subData_RefillCost(param2);
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(this._architecturalBookProxy);
                        if(!_loc4_)
                        {
                           §§pop().subData_RefillEffects(param2);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§push(this._architecturalBookProxy);
                              if(!_loc4_)
                              {
                                 §§pop().subData_RealCurrencyAmount();
                                 if(!(_loc4_ && Boolean(param2)))
                                 {
                                    break;
                                 }
                                 addr407:
                                 §§push(this._architecturalBookProxy);
                                 if(_loc5_)
                                 {
                                    §§pop().subData_RefillEffects(param2);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr588:
                                 §§pop().subData_RefillEffects(param2);
                                 if(!_loc4_)
                                 {
                                    addr592:
                                 }
                                 break;
                              }
                              addr96:
                              §§pop().subData_RefillEffects(param2);
                              if(_loc5_ || Boolean(this))
                              {
                                 §§push(this._architecturalBookProxy);
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    §§pop().subData_RefillMaterial(param2);
                                    if(_loc5_ || Boolean(param2))
                                    {
                                       §§push(this._architecturalBookProxy);
                                       if(!_loc4_)
                                       {
                                          §§pop().subData_RealCurrencyAmount();
                                          if(_loc5_ || Boolean(param2))
                                          {
                                             break;
                                          }
                                          addr356:
                                          §§push(this._architecturalBookProxy);
                                          if(_loc5_ || Boolean(this))
                                          {
                                             addr365:
                                             §§pop().subData_RefillEffects(param2);
                                             if(_loc5_ || Boolean(param2))
                                             {
                                                §§push(this._architecturalBookProxy);
                                                if(_loc5_)
                                                {
                                                   §§pop().subData_RefillDescription(param2);
                                                   if(_loc5_ || Boolean(_loc3_))
                                                   {
                                                      addr387:
                                                      break;
                                                   }
                                                }
                                                addr549:
                                                §§pop().subData_RefillMaterial(param2);
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   addr558:
                                                   §§push(this._architecturalBookProxy);
                                                   if(_loc5_)
                                                   {
                                                      addr562:
                                                      §§pop().subData_RefillDescription(param2);
                                                      if(_loc5_ || Boolean(param1))
                                                      {
                                                      }
                                                      break;
                                                   }
                                                }
                                             }
                                          }
                                          else
                                          {
                                             addr439:
                                             §§pop().subData_RefillSecuritygrade(param2);
                                             if(_loc4_ && Boolean(this))
                                             {
                                             }
                                          }
                                          addr522:
                                          §§push(this._architecturalBookProxy);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             addr531:
                                             §§pop().subData_RefillEffects(param2);
                                             if(!(_loc4_ && Boolean(param1)))
                                             {
                                                addr540:
                                                §§push(this._architecturalBookProxy);
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   §§goto(addr549);
                                                }
                                             }
                                             §§goto(addr558);
                                          }
                                       }
                                       else
                                       {
                                          addr498:
                                          §§pop().subData_RefillSecuritygrade(param2);
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                       §§goto(addr588);
                                    }
                                    break;
                                 }
                                 addr180:
                                 §§pop().subData_RefillOutcome(param2);
                                 if(_loc5_)
                                 {
                                    addr184:
                                    §§push(this._architecturalBookProxy);
                                    if(_loc5_)
                                    {
                                       §§pop().subData_RealCurrencyAmount();
                                       if(!_loc4_)
                                       {
                                          break;
                                       }
                                       addr489:
                                       §§push(this._architecturalBookProxy);
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          §§goto(addr498);
                                       }
                                       else
                                       {
                                          §§goto(addr531);
                                       }
                                    }
                                    §§goto(addr588);
                                 }
                                 break;
                              }
                              addr586:
                              §§goto(addr588);
                              §§push(this._architecturalBookProxy);
                           }
                           else
                           {
                              addr316:
                              §§push(this._architecturalBookProxy);
                              if(!(_loc5_ || Boolean(this)))
                              {
                                 addr582:
                                 §§pop().subData_RefillCost(param2);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr586);
                                 }
                              }
                              §§goto(addr592);
                           }
                           §§pop().subData_RefillOutcome(param2);
                           if(_loc5_ || Boolean(param1))
                           {
                              addr334:
                              §§push(this._architecturalBookProxy);
                              if(!_loc4_)
                              {
                                 addr338:
                                 §§pop().subData_RealCurrencyAmount();
                                 if(_loc5_ || Boolean(this))
                                 {
                                    break;
                                 }
                              }
                              else
                              {
                                 addr513:
                                 §§pop().subData_RefillCost(param2);
                                 if(_loc5_ || Boolean(param2))
                                 {
                                    §§goto(addr522);
                                 }
                              }
                              §§goto(addr540);
                           }
                           else
                           {
                              §§goto(addr407);
                           }
                        }
                        else
                        {
                           addr262:
                           §§pop().subData_RealCurrencyAmount();
                           if(_loc5_)
                           {
                              break;
                           }
                        }
                        break;
                     }
                     addr571:
                     break;
                  }
                  addr398:
                  §§pop().subData_RefillCost(param2);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§goto(addr407);
                  }
                  addr415:
                  §§push(this._architecturalBookProxy);
                  if(_loc5_)
                  {
                     §§pop().subData_RefillDescription(param2);
                     addr419:
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr435:
                        §§push(this._architecturalBookProxy);
                        if(_loc5_)
                        {
                           §§goto(addr439);
                        }
                        §§goto(addr531);
                     }
                     §§goto(addr558);
                  }
                  else
                  {
                     addr467:
                     §§pop().subData_RefillEffects(param2);
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(this._architecturalBookProxy);
                        if(!_loc4_)
                        {
                           addr480:
                           §§pop().subData_RefillMaterial(param2);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§goto(addr489);
                           }
                           §§goto(addr592);
                        }
                        §§goto(addr498);
                     }
                     §§goto(addr407);
                  }
               case 2:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§pop().subData_RefillCost(param2);
                     if(_loc5_)
                     {
                        §§push(this._architecturalBookProxy);
                        if(_loc5_)
                        {
                           §§goto(addr96);
                        }
                        §§goto(addr338);
                     }
                     §§goto(addr435);
                  }
                  §§goto(addr365);
               case 3:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§pop().subData_RefillCost(param2);
                     if(!_loc4_)
                     {
                        §§push(this._architecturalBookProxy);
                        if(!(_loc4_ && Boolean(param2)))
                        {
                           §§pop().subData_RefillEffects(param2);
                           if(_loc5_)
                           {
                              §§push(this._architecturalBookProxy);
                              if(_loc5_)
                              {
                                 §§pop().subData_RefillMaterial(param2);
                                 if(_loc5_)
                                 {
                                    §§push(this._architecturalBookProxy);
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr180);
                                    }
                                    else
                                    {
                                       §§goto(addr398);
                                    }
                                 }
                                 §§goto(addr184);
                              }
                              else
                              {
                                 addr289:
                                 §§pop().subData_RefillEffects(param2);
                                 if(_loc5_ || Boolean(param2))
                                 {
                                    §§push(this._architecturalBookProxy);
                                    if(!(_loc4_ && Boolean(param2)))
                                    {
                                       §§pop().subData_RefillMaterial(param2);
                                       if(!(_loc4_ && Boolean(_loc3_)))
                                       {
                                          §§goto(addr316);
                                       }
                                       §§goto(addr435);
                                    }
                                 }
                              }
                              §§goto(addr571);
                           }
                           §§goto(addr558);
                        }
                        §§goto(addr419);
                     }
                     §§goto(addr407);
                  }
                  §§goto(addr531);
               case 4:
                  §§push(this._architecturalBookProxy);
                  if(_loc5_ || Boolean(param1))
                  {
                     §§pop().subData_RefillCost(param2);
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(this._architecturalBookProxy);
                        if(_loc5_ || Boolean(param1))
                        {
                           §§pop().subData_RefillEffects(param2);
                           if(!_loc4_)
                           {
                              §§push(this._architecturalBookProxy);
                              if(!_loc4_)
                              {
                                 §§pop().subData_RefillMaterial(param2);
                                 if(_loc5_ || Boolean(_loc3_))
                                 {
                                    §§push(this._architecturalBookProxy);
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       §§pop().subData_RefillCCOutcome(param2);
                                       if(!_loc4_)
                                       {
                                          §§push(this._architecturalBookProxy);
                                          if(_loc5_)
                                          {
                                             §§pop().subData_refillResidents(param2);
                                             if(!_loc4_)
                                             {
                                                §§push(this._architecturalBookProxy);
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr262);
                                                }
                                                else
                                                {
                                                   §§goto(addr498);
                                                }
                                             }
                                             §§goto(addr407);
                                          }
                                          §§goto(addr549);
                                       }
                                       §§goto(addr586);
                                    }
                                    else
                                    {
                                       §§goto(addr365);
                                    }
                                 }
                                 §§goto(addr571);
                              }
                           }
                           else
                           {
                              §§goto(addr334);
                           }
                           §§goto(addr540);
                        }
                        §§goto(addr531);
                     }
                     §§goto(addr387);
                  }
                  else
                  {
                     addr276:
                     §§pop().subData_RefillCost(param2);
                     if(!_loc4_)
                     {
                        §§push(this._architecturalBookProxy);
                        if(_loc5_ || Boolean(this))
                        {
                           §§goto(addr289);
                        }
                        §§goto(addr562);
                     }
                  }
                  §§goto(addr558);
               case 5:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr276);
                  }
                  §§goto(addr531);
               case 6:
                  §§push(this._architecturalBookProxy);
                  if(!_loc4_)
                  {
                     §§pop().subData_RefillCost(param2);
                     if(!_loc4_)
                     {
                        §§goto(addr356);
                     }
                     else
                     {
                        §§goto(addr435);
                     }
                  }
                  §§goto(addr549);
               case 7:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc5_ || Boolean(_loc3_)))
                  {
                     addr454:
                     §§pop().subData_RefillCost(param2);
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        §§push(this._architecturalBookProxy);
                        if(!_loc4_)
                        {
                           §§goto(addr467);
                        }
                     }
                     break;
                  }
                  §§goto(addr398);
                  §§goto(addr549);
               case 8:
                  §§push(this._architecturalBookProxy);
                  if(_loc5_)
                  {
                     §§goto(addr454);
                  }
                  §§goto(addr480);
               case 9:
                  §§push(this._architecturalBookProxy);
                  if(!(_loc4_ && Boolean(param2)))
                  {
                     §§goto(addr513);
                  }
                  §§goto(addr549);
               case 10:
                  §§push(this._architecturalBookProxy);
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr582);
                  }
                  §§goto(addr407);
            }
            return true;
            addr32:
         }
         this._architecturalBookProxy.verifiedBlueprintVo.bluePrintVO = param2;
         §§goto(addr32);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(!_loc2_)
            {
               this.removeListener();
               if(_loc1_)
               {
                  this.destroyGuiInfolayer();
                  if(_loc2_)
                  {
                  }
               }
            }
            sendNotification(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_CLOSED);
         }
      }
      
      private function checkTemplate(param1:BlueprintVo) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:String = this.component.sideMenuComponent.selectedItem.type;
         var _loc3_:String = this.getPossibleTemplateClass(_loc2_,param1).NAME;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§push(this._currentViewStack);
            if(!_loc5_)
            {
               §§push(Boolean(§§pop().length));
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§pop();
                        §§goto(addr99);
                     }
                  }
               }
               §§goto(addr71);
            }
            addr71:
            if(§§pop())
            {
               if(_loc4_)
               {
                  this.updateBlueprintVoinTemplate(param1);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr114);
            }
            else
            {
               §§goto(addr99);
            }
            return;
            §§push(§§pop()[this._currentViewStack.length - 1].name == _loc3_);
         }
      }
      
      private function pushTemplate(param1:Group) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this._currentViewStack);
            if(!_loc2_)
            {
               if(§§pop().length)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               addr62:
               §§push(this._currentViewStack);
            }
            §§pop().push(param1);
            if(!(_loc2_ && _loc2_))
            {
               addr75:
               this.component.addElement(param1);
               addr73:
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
            }
            addr79:
            this.invalidateBackButton();
            return;
         }
         §§push(this.component);
         if(!_loc2_)
         {
            §§pop().removeElement(this._currentViewStack[this._currentViewStack.length - 1]);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§goto(addr62);
            }
            §§goto(addr73);
         }
         §§goto(addr75);
      }
      
      private function popTemplate() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = undefined;
         if(_loc3_)
         {
            §§push(this._currentViewStack);
            if(_loc3_ || _loc2_)
            {
               if(§§pop().length)
               {
                  if(_loc3_ || _loc1_)
                  {
                     §§push(this._currentViewStack);
                     if(_loc3_ || _loc1_)
                     {
                     }
                     addr167:
                     if(§§pop().length)
                     {
                        if(_loc3_ || _loc1_)
                        {
                        }
                     }
                  }
                  this.component.addElement(this._currentViewStack[this._currentViewStack.length - 1]);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr190);
               }
               addr158:
               §§goto(addr167);
               §§push(this._currentViewStack);
            }
            _loc1_ = §§pop().pop();
            if(!(_loc2_ && Boolean(this)))
            {
               if(_loc1_.center != null)
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     _loc1_.center.centerItem.removeEventListener("permissionFeatureClick",this.handleFeatureClick);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr147:
                     this.component.removeElement(_loc1_);
                     if(_loc3_)
                     {
                        addr153:
                        this.checkSubMenuOpen(findOutType(_loc1_));
                     }
                     §§goto(addr158);
                  }
                  addr114:
                  _loc1_.removeEventListener("securitygradeFeatureClick",this.handleFeatureClick);
                  if(_loc3_)
                  {
                     addr121:
                     _loc1_.removeEventListener("left",this.handleLeftClick);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
                  _loc1_.removeEventListener("right",this.handleRightClick);
                  if(!_loc2_)
                  {
                     _loc1_.removeEventListener("buildNow",this.handleBuildNow);
                     if(!_loc2_)
                     {
                        §§goto(addr147);
                     }
                     §§goto(addr153);
                  }
                  §§goto(addr158);
               }
               _loc1_.removeEventListener("effectFeatureClick",this.handleFeatureClick);
               if(!_loc2_)
               {
                  _loc1_.removeEventListener("restrictionFeatureClick",this.handleFeatureClick);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr121);
               }
            }
            _loc1_.removeEventListener("residentFeatureClick",this.handleFeatureClick);
            if(!_loc2_)
            {
               §§goto(addr114);
            }
            §§goto(addr153);
         }
         this.invalidateBackButton();
         addr190:
      }
      
      private function invalidateBackButton() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._currentViewStack.length <= 1)
            {
               if(_loc1_ || Boolean(this))
               {
                  §§push(this.component);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(false);
                     if(!_loc2_)
                     {
                        §§pop().showBackButton = §§pop();
                        if(!(_loc1_ || _loc2_))
                        {
                           addr70:
                           §§push(this.component);
                        }
                     }
                  }
                  else
                  {
                     addr66:
                     §§push(true);
                  }
                  §§pop().showBackButton = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr70);
                  }
               }
               §§goto(addr78);
            }
            else
            {
               §§push(this.component);
               if(_loc1_)
               {
                  §§goto(addr66);
               }
            }
            §§pop().backButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.back");
            §§goto(addr78);
         }
         addr78:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.ARCHITECT_SIDE_ENTRIES_AVAILABLE,ApplicationNotificationConstants.INVENTORY_PERMISSIONS_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:PlayfieldItemPermissionDTO = null;
         var _loc3_:BlueprintVo = null;
         var _loc4_:* = param1.getName();
         if(_loc5_)
         {
            §§push(ApplicationNotificationConstants.ARCHITECT_SIDE_ENTRIES_AVAILABLE);
            if(_loc5_)
            {
               §§push(_loc4_);
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc6_)
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                           addr218:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_PERMISSIONS_CHANGED);
                     if(_loc5_)
                     {
                        §§push(_loc4_);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc5_)
                              {
                                 §§push(1);
                                 if(_loc5_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED);
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 §§push(_loc4_);
                                 if(_loc5_ || Boolean(param1))
                                 {
                                 }
                              }
                           }
                           addr215:
                           §§push(3);
                           if(_loc5_)
                           {
                              §§goto(addr218);
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                        }
                        §§goto(addr215);
                     }
                  }
                  §§goto(addr223);
               }
               §§goto(addr214);
            }
            addr214:
            if(§§pop() === §§pop())
            {
               §§goto(addr215);
            }
            else
            {
               §§push(4);
            }
            addr223:
            switch(§§pop())
            {
               case 0:
                  this.handleAddedToStage();
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
                  break;
               case 1:
               case 2:
               case 3:
                  _loc2_ = param1.getBody() as PlayfieldItemPermissionDTO;
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(this._currentViewStack);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        if(§§pop().length > 1)
                        {
                           if(_loc5_)
                           {
                              §§push(this._currentViewStack);
                              if(_loc5_)
                              {
                              }
                           }
                           addr83:
                           §§push(this._currentViewStack);
                           if(!_loc6_)
                           {
                              addr91:
                              _loc3_ = §§pop()[this._currentViewStack.length - 1].data;
                              addr89:
                              if(!_loc6_)
                              {
                                 if(_loc2_ != null)
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                    addr122:
                                 }
                                 addr119:
                                 this.updateBlueprintVoinTemplate(_loc3_);
                                 §§goto(addr122);
                              }
                              _loc3_.permission = _loc2_;
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr119);
                              }
                              §§goto(addr122);
                           }
                        }
                        else
                        {
                           §§push(this._currentViewStack);
                        }
                        if(§§pop().length == 1)
                        {
                           if(!_loc6_)
                           {
                              this.handleAddedToStage(null);
                           }
                        }
                     }
                     §§push(this._currentViewStack);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§push(§§pop().length - 1);
                        if(!_loc6_)
                        {
                           if(§§pop()[§§pop()].data is BlueprintVo)
                           {
                              if(_loc5_)
                              {
                                 §§goto(addr83);
                              }
                           }
                           §§goto(addr122);
                        }
                        §§goto(addr91);
                     }
                     §§goto(addr89);
                  }
            }
            return;
            §§push(_loc4_);
         }
         §§push(2);
         if(_loc5_)
         {
         }
         §§goto(addr223);
      }
      
      public function get component() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      private function checkSubMenuOpen(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(!_loc4_)
         {
            §§push(BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(!(_loc3_ || Boolean(param1)))
                        {
                           addr170:
                        }
                     }
                  }
                  else
                  {
                     §§push(BlueprintGroupConstants.BLUEPRINT_PRODUCTION);
                     if(!_loc4_)
                     {
                        §§push(_loc2_);
                        if(_loc3_ || Boolean(this))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 §§push(1);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr191:
                                 §§push(3);
                                 if(_loc4_)
                                 {
                                    addr223:
                                 }
                              }
                           }
                           else
                           {
                              §§push(BlueprintGroupConstants.BLUEPRINT_SHOP);
                              if(_loc3_ || Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr267);
                        }
                        addr236:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              addr246:
                              §§push(5);
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        else
                        {
                           addr253:
                           if(BlueprintGroupConstants.BLUEPRINT_SPECIAL !== _loc2_)
                           {
                              §§push(7);
                           }
                        }
                        §§goto(addr267);
                     }
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(2);
                              if(_loc3_)
                              {
                                 §§goto(addr170);
                              }
                              else
                              {
                                 addr262:
                              }
                           }
                           §§goto(addr267);
                        }
                        else
                        {
                           §§push(BlueprintGroupConstants.BLUEPRINT_POWERPLANT);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr236);
                           }
                           addr233:
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                              §§goto(addr236);
                           }
                           §§goto(addr253);
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§goto(addr191);
                        }
                        else
                        {
                           §§goto(addr246);
                        }
                     }
                     else
                     {
                        §§push(BlueprintGroupConstants.BLUEPRINT_DECORATION);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                        §§goto(addr233);
                     }
                  }
                  §§goto(addr267);
                  §§goto(addr267);
               }
               §§goto(addr207);
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               addr207:
               if(§§pop() === §§pop())
               {
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     §§goto(addr246);
                  }
               }
               else
               {
                  §§push(BlueprintGroupConstants.BLUEPRINT_GROUNDS);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr233);
                  }
                  §§goto(addr253);
               }
               §§goto(addr267);
            }
            §§goto(addr253);
         }
         §§push(4);
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr223);
         }
         else
         {
            §§goto(addr262);
         }
      }
   }
}

