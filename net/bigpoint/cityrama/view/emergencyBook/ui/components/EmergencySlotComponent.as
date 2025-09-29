package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.emergencyBook.ui.skins.EmergencySlotListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class EmergencySlotComponent extends VGroup
   {
      private var _1449269008headerComponent:HeaderComponent;
      
      private var _1872820157requiredSpecialists:LocaLabel;
      
      private var _1711535228specialistSlots:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyAssignVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function EmergencySlotComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr108);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc1_))
         {
            this.percentWidth = 100;
            if(_loc1_)
            {
               this.percentHeight = 100;
               if(!_loc2_)
               {
                  this.gap = 2;
                  if(_loc1_ || _loc2_)
                  {
                     this.verticalAlign = "top";
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr103);
                  }
               }
               §§goto(addr92);
            }
         }
         this.horizontalAlign = "center";
         if(_loc1_ || Boolean(this))
         {
            addr92:
            this.mxmlContent = [this._EmergencySlotComponent_HeaderComponent1_i(),this._EmergencySlotComponent_LocaLabel1_i(),this._EmergencySlotComponent_List1_i()];
            if(!_loc2_)
            {
               addr103:
               this.addEventListener("creationComplete",this.___EmergencySlotComponent_VGroup1_creationComplete);
               §§goto(addr108);
            }
            addr108:
            return;
         }
         §§goto(addr103);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && _loc3_))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyAssignVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || Boolean(param1))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
               this._dataIsDirty = true;
               if(!(_loc3_ && _loc3_))
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:ProfessionalSlotVo = null;
         if(!_loc8_)
         {
            super.commitProperties();
            if(!_loc8_)
            {
               if(this._dataIsDirty)
               {
                  if(!(_loc8_ && Boolean(this)))
                  {
                     this._dataIsDirty = false;
                  }
               }
               §§goto(addr153);
            }
         }
         _loc1_ = new ArrayCollection();
         if(_loc7_ || Boolean(_loc2_))
         {
            §§push(int(this._data.professionalSlots.length));
            if(_loc7_)
            {
               _loc2_ = §§pop();
               if(_loc7_ || Boolean(_loc1_))
               {
                  §§push(0);
                  if(_loc7_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            _loc3_ = §§pop();
         }
         addr80:
         for each(_loc4_ in this._data.professionalSlots)
         {
            if(!_loc8_)
            {
               _loc1_.addItem(_loc4_);
               if(!_loc7_)
               {
                  continue;
               }
               if(_loc4_.empty)
               {
                  continue;
               }
               if(_loc8_)
               {
                  continue;
               }
            }
            _loc3_++;
         }
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            this.specialistSlots.dataProvider = _loc1_;
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               this.requiredSpecialists.text = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.specialistSelectionRequired")).replace("{0}",_loc3_).replace("{1}",_loc2_);
            }
         }
         addr153:
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.headerComponent);
            if(_loc2_ || Boolean(this))
            {
               §§pop().label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.specialistSelection"));
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         addr58:
         §§pop().labelDisplay.styleName = "StatusBarStyleright";
         addr61:
         this.headerComponent;
      }
      
      private function _EmergencySlotComponent_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "headerComponent";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            this.headerComponent = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         addr85:
         return _loc1_;
      }
      
      private function _EmergencySlotComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "specialistRequirements";
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         _loc1_.id = "requiredSpecialists";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         addr79:
         this.requiredSpecialists = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            BindingManager.executeBindings(this,"requiredSpecialists",this.requiredSpecialists);
         }
         return _loc1_;
      }
      
      private function _EmergencySlotComponent_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.itemRenderer = this._EmergencySlotComponent_ClassFactory1_c();
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr111);
               }
            }
            §§goto(addr105);
         }
         _loc1_.setStyle("skinClass",EmergencySlotListSkin);
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "specialistSlots";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr95);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr95:
            this.specialistSlots = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr105:
               BindingManager.executeBindings(this,"specialistSlots",this.specialistSlots);
               §§goto(addr111);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr105);
      }
      
      private function _EmergencySlotComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = SpecialistSlotItemrenderer;
         }
         return _loc1_;
      }
      
      public function ___EmergencySlotComponent_VGroup1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : HeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1449269008headerComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1449269008headerComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get requiredSpecialists() : LocaLabel
      {
         return this._1872820157requiredSpecialists;
      }
      
      public function set requiredSpecialists(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1872820157requiredSpecialists;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1872820157requiredSpecialists = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"requiredSpecialists",_loc2_,param1));
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get specialistSlots() : List
      {
         return this._1711535228specialistSlots;
      }
      
      public function set specialistSlots(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1711535228specialistSlots;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1711535228specialistSlots = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialistSlots",_loc2_,param1));
         addr73:
      }
   }
}

