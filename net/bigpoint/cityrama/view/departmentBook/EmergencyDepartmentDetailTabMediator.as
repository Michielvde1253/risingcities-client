package net.bigpoint.cityrama.view.departmentBook
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentSideMenuProxy;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.model.departmentBook.vo.ProfessionalDepartmentSlotVo;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.DepartmentDetailViewVo;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.DepartmentDetailTabComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.DepartmentSlotItemrenderer;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.InfraUpgradeProgressComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.SideMenuDepartmentBook;
   import net.bigpoint.util.RandomUtilities;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class EmergencyDepartmentDetailTabMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "EmergencyDepartmentDetailTabMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "EmergencyDepartmentDetailTabMediator";
      }
      
      private var _component:DepartmentDetailTabComponent;
      
      private var _data:DepartmentDetailViewVo;
      
      private var _sideMenuProxy:DepartmentSideMenuProxy;
      
      private var _mainLayerProxy:MainLayerProxy;
      
      private var _departmentTabProxy:DepartmentTabProxy;
      
      private var _emergencyLayerProxy:EmergencyLayerProxy;
      
      private var _sideMenu:SideMenuDepartmentBook;
      
      private var _professionalDetailMediator:EmergencyDepartmentProfessionalDetailTabMediator;
      
      public function EmergencyDepartmentDetailTabMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(NAME,param1);
         }
      }
      
      public function init(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!this._component)
            {
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr31);
         }
         this._component = new DepartmentDetailTabComponent();
         if(_loc2_)
         {
            addr31:
            this.removeListener();
            if(_loc2_ || Boolean(this))
            {
               this.setupSideMenu();
               if(_loc2_ || Boolean(this))
               {
                  this.setLayerData(this._mainLayerProxy.getDepartmentDetailViewVo(param1));
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr89);
            }
            this.container.contentGroup.addElement(this._component);
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         addr89:
         this.addListener();
      }
      
      private function addListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._component);
            if(_loc1_ || Boolean(this))
            {
               §§push(DepartmentSlotItemrenderer.SLOT_CLICKED);
               if(_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.handleSlotClick);
                  addr107:
                  if(!_loc2_)
                  {
                     §§push(this._component);
                     if(!_loc2_)
                     {
                        §§push(InfraUpgradeProgressComponent.UPGRADE_BUILDING);
                        if(_loc1_ || _loc2_)
                        {
                        }
                        §§goto(addr97);
                     }
                     addr95:
                     addr97:
                     §§pop().addEventListener(§§pop(),this.instaUpgradeHandler);
                     if(_loc1_ || _loc2_)
                     {
                     }
                     return;
                     §§push(InfraUpgradeProgressComponent.INSTA_UPGRADE_BUILDING);
                  }
                  this.container.addEventListener(PaperPopupWindow.BACK,this.resetDetailView);
                  §§goto(addr97);
               }
               §§pop().addEventListener(§§pop(),this.handleUpgrade);
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr97);
            }
            addr72:
            §§push(InfraUpgradeProgressComponent.OPEN_RC_REBUY);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.openRcRebuyHandler);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr95);
                  §§push(this._component);
               }
               §§goto(addr107);
            }
            §§goto(addr97);
         }
         §§push(this._component);
         if(_loc1_ || _loc1_)
         {
            §§goto(addr72);
         }
         §§goto(addr95);
      }
      
      private function setLayerData(param1:DepartmentDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(_loc2_)
            {
               this._sideMenuProxy.currentType = this._data.type;
               if(_loc3_ && _loc3_)
               {
               }
            }
            this._component.data = this._data;
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr27);
         }
         this.prepareProxies();
         addr27:
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this._sideMenuProxy = facade.retrieveProxy(DepartmentSideMenuProxy.NAME) as DepartmentSideMenuProxy;
            if(_loc2_)
            {
               this._mainLayerProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
               if(_loc1_)
               {
               }
            }
            this._departmentTabProxy = facade.retrieveProxy(DepartmentTabProxy.NAME) as DepartmentTabProxy;
            if(_loc2_)
            {
               this._emergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
            }
         }
      }
      
      private function setupSideMenu() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._sideMenu);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this.container);
                     if(!_loc2_)
                     {
                        if(§§pop().sideMenuComponent)
                        {
                           if(!(_loc2_ && _loc2_))
                           {
                              this._sideMenu = this.container.sideMenuComponent;
                              if(_loc1_ || _loc2_)
                              {
                                 addr115:
                                 §§push(this._sideMenu);
                                 if(!_loc2_)
                                 {
                                    addr119:
                                    §§push(this._sideMenuProxy);
                                    if(!_loc2_)
                                    {
                                       §§pop().dataProvider = §§pop().entries;
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    addr154:
                                    §§pop().selectedIndex = §§pop().getIndexByType(this._sideMenuProxy.currentType);
                                    if(_loc1_ || _loc1_)
                                    {
                                       addr166:
                                       this.handleSideMenuIndexChange(null);
                                    }
                                 }
                              }
                           }
                           else
                           {
                              addr102:
                              §§push(this.container);
                           }
                           addr127:
                           §§push(this._sideMenu);
                           if(_loc1_ || _loc1_)
                           {
                           }
                           §§goto(addr154);
                           §§push(this._sideMenuProxy);
                        }
                        else
                        {
                           §§push(this.container);
                           if(!_loc2_)
                           {
                              §§pop().sideMenu.removeAllElements();
                              if(!(_loc2_ && _loc1_))
                              {
                                 this._sideMenu = new SideMenuDepartmentBook();
                                 if(_loc1_ || _loc2_)
                                 {
                                    §§push(this._sideMenu);
                                    if(!_loc2_)
                                    {
                                       §§push(100);
                                       if(!_loc2_)
                                       {
                                          §§pop().percentWidth = §§pop();
                                          if(_loc2_ && _loc1_)
                                          {
                                          }
                                          §§goto(addr115);
                                       }
                                       addr99:
                                       §§pop().percentHeight = §§pop();
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    §§goto(addr119);
                                 }
                              }
                              §§goto(addr102);
                           }
                        }
                     }
                     §§pop().sideMenu.addElement(this._sideMenu);
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr115);
                     }
                     §§goto(addr127);
                  }
                  return;
               }
               addr150:
               §§goto(addr127);
               §§push(this._sideMenu);
            }
            §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleSideMenuIndexChange);
            if(!_loc2_)
            {
               §§goto(addr150);
            }
            §§goto(addr166);
         }
         §§push(this._sideMenu);
         if(!_loc2_)
         {
            §§goto(addr99);
            §§push(100);
         }
         §§goto(addr127);
      }
      
      private function handleSideMenuIndexChange(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this._sideMenu);
            if(_loc3_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  addr97:
                  §§push(this._sideMenuProxy);
                  if(_loc3_)
                  {
                     addr102:
                     if(§§pop().currentType != this._sideMenu.selectedItem.type)
                     {
                        if(!_loc2_)
                        {
                           addr109:
                           §§push(this._sideMenuProxy);
                        }
                     }
                  }
                  §§pop().currentType = this._sideMenu.selectedItem.type;
                  if(!_loc2_)
                  {
                     addr118:
                     this.resetDetailView();
                  }
               }
               §§goto(addr120);
            }
            §§goto(addr32);
         }
         §§push(this._sideMenu);
         if(!_loc2_)
         {
            addr32:
            §§push(§§pop().selectedItem == null);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr61:
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr69);
                  }
                  else
                  {
                     §§goto(addr109);
                  }
               }
               else
               {
                  §§push(this._sideMenuProxy);
                  if(!_loc2_)
                  {
                     §§push(§§pop().currentType);
                     if(_loc3_)
                     {
                        if(§§pop() == ServerTagConstants.FIRE_DEPARTMENT)
                        {
                           if(_loc3_)
                           {
                              sendNotification(VirtualTaskNotificationInterest.FIRE_DEPARTMENT_LAYER_OPENED);
                              if(_loc2_)
                              {
                              }
                              addr120:
                              return;
                           }
                           §§goto(addr118);
                        }
                        §§goto(addr97);
                     }
                     §§goto(addr102);
                  }
               }
               §§goto(addr97);
            }
            §§pop();
            if(!_loc2_)
            {
               addr58:
               §§goto(addr61);
               §§push(!this._sideMenu.selectedItem.enable);
            }
            addr69:
            return;
         }
         §§goto(addr58);
      }
      
      private function handleSlotClick(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = false;
         var _loc2_:ProfessionalDepartmentSlotVo = param1.target.data as ProfessionalDepartmentSlotVo;
         if(_loc5_)
         {
            §§push(_loc2_.empty);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§push(_loc2_.activeAcademy);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr83);
               }
               else
               {
                  §§push(_loc2_.canLevelUp);
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc3_ = §§pop();
                        addr126:
                        if(!_loc4_)
                        {
                           addr110:
                           §§push(_loc3_);
                        }
                        this.initProfessionalDetailView(_loc2_.professionalId);
                        if(!_loc4_)
                        {
                           §§goto(addr132);
                        }
                        §§goto(addr162);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     sendNotification(MiniLayerConstants.OPEN_MINI_PROFESSIONAL_LEVELUP,_loc2_.professionalId);
                     if(_loc5_)
                     {
                     }
                     §§goto(addr150);
                  }
                  §§goto(addr162);
               }
               this.cleanContainer();
               if(!_loc4_)
               {
                  §§goto(addr126);
               }
               §§goto(addr162);
            }
            if(§§pop())
            {
               if(_loc5_)
               {
                  §§push(this.container);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop().dispatchEvent(new Event(Event.CLOSE));
                     if(!(_loc4_ && _loc3_))
                     {
                        sendNotification(ApplicationNotificationConstants.ACADEMY_OPEN);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§goto(addr83);
                        }
                     }
                     else
                     {
                        §§goto(addr110);
                     }
                     §§goto(addr162);
                  }
                  §§goto(addr134);
               }
               §§goto(addr83);
            }
         }
         addr83:
         StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
         if(_loc4_ && Boolean(param1))
         {
            addr134:
            this.container.showBackButton = true;
            if(_loc5_ || Boolean(param1))
            {
               addr150:
               if(_loc2_.profDepartment == ServerTagConstants.FIRE_DEPARTMENT)
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            addr162:
            sendNotification(VirtualTaskNotificationInterest.FIRE_DEPARTMENT_LAYER_OPENED);
            addr132:
         }
      }
      
      private function initProfessionalDetailView(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._departmentTabProxy.displayedProfessionalVo = this._emergencyLayerProxy.getDepartmentProfessionalDetailVoById(param1);
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         §§push(this._professionalDetailMediator);
         if(_loc3_)
         {
            if(!§§pop())
            {
               if(!_loc2_)
               {
                  this._professionalDetailMediator = new EmergencyDepartmentProfessionalDetailTabMediator(this.container);
                  if(_loc3_)
                  {
                     addr54:
                     facade.registerMediator(this._professionalDetailMediator);
                     if(!_loc2_)
                     {
                        addr62:
                        this._professionalDetailMediator.init();
                        addr60:
                     }
                     return;
                  }
               }
            }
            §§goto(addr60);
         }
         §§goto(addr62);
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.container.contentGroup.removeAllElements();
         }
      }
      
      private function handleUpgrade(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && _loc3_))
            {
               sendNotification(MiniLayerConstants.OPEN_MINI_INFRA_UPGRADE,this._data.buildingId);
            }
         }
      }
      
      public function get container() : EmergencyDepartmentBook
      {
         return super.viewComponent as EmergencyDepartmentBook;
      }
      
      private function resetDetailView(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.cleanContainer();
            if(!_loc3_)
            {
               this.container.showBackButton = false;
               if(_loc2_ || Boolean(param1))
               {
               }
               §§goto(addr51);
            }
         }
         this.resetProfessionalDetailMediator();
         if(_loc2_ || Boolean(param1))
         {
            this.init(this._sideMenuProxy.currentType);
         }
         addr51:
      }
      
      private function resetProfessionalDetailMediator() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._professionalDetailMediator = null;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr29);
         }
         facade.removeMediator(EmergencyDepartmentProfessionalDetailTabMediator.NAME);
         addr29:
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            RandomUtilities.removestackCall(this.resetDetailView);
            if(!_loc2_)
            {
               super.onRemove();
               if(_loc2_)
               {
               }
               §§goto(addr39);
            }
         }
         this.removeListener();
         addr39:
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._component);
            if(!(_loc2_ && _loc2_))
            {
               §§push(DepartmentSlotItemrenderer.SLOT_CLICKED);
               if(_loc1_ || _loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleSlotClick);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
               §§goto(addr61);
            }
            addr59:
            addr61:
            §§pop().removeEventListener(§§pop(),this.handleUpgrade);
            if(_loc1_)
            {
               this.container.removeEventListener(PaperPopupWindow.BACK,this.resetDetailView);
            }
            addr73:
            return;
            §§push(InfraUpgradeProgressComponent.UPGRADE_BUILDING);
         }
         §§goto(addr59);
         §§push(this._component);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.PROFESSIONALS_DISMISS,ApplicationNotificationConstants.REALCURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(ApplicationNotificationConstants.PROFESSIONALS_DISMISS);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr80);
            }
            addr80:
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                        addr89:
                     }
                  }
                  §§goto(addr94);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr94:
            switch(§§pop())
            {
               case 0:
               case 1:
                  RandomUtilities.addstackCall(this.resetDetailView);
                  if(_loc3_ || Boolean(this))
                  {
                     break;
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr89);
         }
         §§goto(addr94);
      }
      
      private function openRcRebuyHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.stopPropagation();
            if(_loc3_ || _loc3_)
            {
               facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
            }
         }
      }
      
      private function instaUpgradeHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && _loc3_))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
               if(!_loc3_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,this._data.buildingId);
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            this.container.dispatchEvent(new Event(Event.CLOSE));
         }
      }
   }
}

