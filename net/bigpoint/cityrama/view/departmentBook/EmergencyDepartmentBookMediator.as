package net.bigpoint.cityrama.view.departmentBook
{
   import flash.events.Event;
   import mx.collections.ArrayCollection;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentSideMenuProxy;
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.events.IndexChangeEvent;
   
   public class EmergencyDepartmentBookMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "EmergencyDepartmentBookMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "EmergencyDepartmentBookMediator";
      }
      
      private var _departmentTabProxy:DepartmentTabProxy;
      
      private var _departmentSideMenuProxy:DepartmentSideMenuProxy;
      
      public function EmergencyDepartmentBookMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(NAME,param2);
            if(_loc4_ || Boolean(param1))
            {
               this.prepareProxies();
               if(_loc3_)
               {
               }
               §§goto(addr40);
            }
         }
         this.setupListener();
         addr40:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.onRegister();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr42);
         }
         sendNotification(ApplicationNotificationConstants.HUD_SWITCH_RESCOURCE,ServerResConst.RESOURCE_EDUCATIONPOINTS);
         addr42:
      }
      
      private function prepareProxies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._departmentTabProxy = facade.retrieveProxy(DepartmentTabProxy.NAME) as DepartmentTabProxy;
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr51);
         }
         this._departmentSideMenuProxy = facade.retrieveProxy(DepartmentSideMenuProxy.NAME) as DepartmentSideMenuProxy;
         addr51:
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.component);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().addEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               §§goto(addr50);
            }
            §§goto(addr45);
         }
         addr45:
         §§pop().addEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         addr50:
         this.component;
      }
      
      private function setTabs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.component.departmentBookTabData = this._departmentTabProxy.tabs;
         }
      }
      
      private function handleTabIndexChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1)
            {
               if(_loc3_)
               {
                  if(param1.newIndex != param1.oldIndex)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               this._departmentTabProxy.selectedIndex = param1.newIndex;
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         §§push(this.component);
         if(_loc3_)
         {
            §§push(true);
            if(_loc3_)
            {
               §§pop().showBackButton = §§pop();
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§push(this.component);
               }
               §§goto(addr69);
            }
            §§goto(addr66);
         }
         addr66:
         §§pop().showBackButton = §§pop();
         if(_loc3_)
         {
            §§goto(addr69);
         }
         addr69:
         this.cleanContainer();
         if(!_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.DEPARTMENTBOOK_TAB_CHANGE,{
               "container":this.component,
               "cat":this._departmentSideMenuProxy.currentType
            });
         }
         false;
      }
      
      private function cleanContainer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.component);
            if(!_loc1_)
            {
               if(§§pop().contentGroup)
               {
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               §§goto(addr45);
            }
            §§goto(addr43);
         }
         addr43:
         §§pop().contentGroup.removeAllElements();
         addr45:
         this.component;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.onRemove();
            if(_loc1_ || Boolean(this))
            {
               this.removeListener();
               if(_loc1_)
               {
               }
               §§goto(addr79);
            }
            §§goto(addr58);
         }
         this._departmentTabProxy.selectedIndex = -1;
         if(_loc1_ || _loc2_)
         {
            addr58:
            facade.removeMediator(EmergencyDepartmentDetailTabMediator.NAME);
            if(!_loc2_)
            {
               addr64:
               facade.removeMediator(EmergencyDepartmentProfessionalDetailTabMediator.NAME);
               if(_loc1_ || _loc1_)
               {
                  sendNotification(VirtualTaskNotificationInterest.FIRE_DEPARTMENT_LAYER_CLOSED);
               }
            }
            addr79:
            return;
         }
         §§goto(addr64);
      }
      
      private function removeListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().removeEventListener(Event.CLOSE,this.handleClose);
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().removeEventListener(IndexChangeEvent.CHANGE,this.handleTabIndexChanged);
         addr51:
         this.component;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.setTabs();
            if(_loc3_)
            {
               if(param1.index)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr111);
               }
               else
               {
                  §§push(this._departmentTabProxy);
                  if(!_loc2_)
                  {
                     §§pop().selectedIndex = 0;
                     if(!(_loc2_ && _loc3_))
                     {
                        addr50:
                        §§push(this._departmentTabProxy);
                        if(_loc3_)
                        {
                        }
                        addr111:
                        §§goto(addr109);
                     }
                     §§goto(addr117);
                  }
               }
               §§goto(addr61);
            }
            if(param1.cat)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._departmentSideMenuProxy.currentType = param1.cat;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr111);
            }
            §§goto(addr105);
         }
         §§push(this._departmentTabProxy);
         if(_loc3_)
         {
            §§pop().selectedIndex = param1.index as int;
            if(_loc3_)
            {
               §§goto(addr50);
            }
            §§goto(addr111);
         }
         addr61:
         §§push(§§pop().selectedIndex);
         if(_loc3_ || _loc3_)
         {
            §§push(DepartmentTabProxy.DEPARTMENT_INDEX);
            if(_loc3_ || _loc3_)
            {
               if(§§pop() == §§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               addr105:
               this.handleTabIndexChanged();
               if(_loc3_)
               {
                  addr109:
                  §§goto(addr114);
               }
               §§goto(addr117);
            }
            addr114:
            §§goto(addr112);
         }
         addr112:
         if(this._departmentTabProxy.selectedIndex != DepartmentTabProxy.DEPARTMENT_INDEX)
         {
            if(!_loc2_)
            {
               addr117:
               this.component.tabBar.addEventListener(FlexEvent.UPDATE_COMPLETE,this.setTabBarSelectedIndex);
            }
         }
      }
      
      private function setTabBarSelectedIndex(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.component);
            if(_loc3_ || _loc3_)
            {
               §§pop().tabBar.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.setTabBarSelectedIndex);
               if(_loc3_ || Boolean(this))
               {
                  §§push(this.component);
               }
            }
            §§pop().tabBar.selectedIndex = this._departmentTabProxy.selectedIndex;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.DEACTIVATE_EMERGENCY_FEATURE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr63);
         }
         §§push(0);
         if(_loc4_ && Boolean(_loc2_))
         {
         }
         addr63:
         if(ApplicationNotificationConstants.DEACTIVATE_EMERGENCY_FEATURE !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.deactivateDepartmentTab();
               if(_loc3_)
               {
                  break;
               }
         }
      }
      
      private function deactivateDepartmentTab() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:TabsVo = null;
         var _loc4_:TabsVo = null;
         var _loc1_:ArrayCollection = this._departmentTabProxy.tabs;
         var _loc2_:ArrayCollection = new ArrayCollection();
         for each(_loc4_ in _loc1_.source)
         {
            _loc3_ = new TabsVo();
            if(_loc8_)
            {
               _loc3_.hasNews = _loc4_.hasNews;
               if(_loc8_)
               {
                  _loc3_.styleName = _loc4_.styleName;
                  if(_loc7_ && Boolean(this))
                  {
                     continue;
                  }
                  _loc3_.tooltip = _loc4_.tooltip;
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     _loc3_.tabLabel = _loc4_.tabLabel;
                     if(_loc8_)
                     {
                        _loc3_.isLocked = _loc4_.isLocked;
                        if(_loc7_ && Boolean(_loc3_))
                        {
                        }
                     }
                     addr119:
                     _loc3_.isLocked = true;
                     if(_loc7_ && Boolean(_loc1_))
                     {
                        continue;
                     }
                  }
               }
               addr129:
               _loc2_.addItem(_loc3_);
               continue;
            }
            if(_loc4_.styleName == DepartmentTabProxy.STYLE_TAB_DEPARTMENT)
            {
               if(_loc7_ && Boolean(_loc1_))
               {
                  continue;
               }
               §§goto(addr119);
            }
            §§goto(addr129);
         }
         if(_loc8_)
         {
            this.component.departmentBookTabData = _loc2_;
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      public function get component() : EmergencyDepartmentBook
      {
         return super.viewComponent as EmergencyDepartmentBook;
      }
   }
}

