package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentProfessionalListVo;
   import net.bigpoint.cityrama.model.departmentBook.vo.ProfessionalDepartmentSlotVo;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.emergencyBook.ui.skins.SpecialistSlotListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class DepartmentSlotComponent extends VGroup
   {
      private var _1449269008headerComponent:HeaderComponent;
      
      private var _317481311professionalAmount:LocaLabel;
      
      private var _1795991707professionalList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:DepartmentProfessionalListVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function DepartmentSlotComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_)
                  {
                     this.percentHeight = 100;
                     if(!(_loc1_ && _loc2_))
                     {
                        this.verticalAlign = "top";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr78:
               this.mxmlContent = [this._DepartmentSlotComponent_HeaderComponent1_i(),this._DepartmentSlotComponent_LocaLabel1_i(),this._DepartmentSlotComponent_List1_i()];
            }
            §§goto(addr87);
         }
         this.horizontalAlign = "center";
         if(!_loc1_)
         {
            §§goto(addr78);
         }
         addr87:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:DepartmentProfessionalListVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                     this._dataIsDirty = true;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         invalidateProperties();
         addr52:
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:ArrayCollection = null;
         var _loc2_:ProfessionalDepartmentSlotVo = null;
         if(_loc6_ || Boolean(_loc2_))
         {
            super.commitProperties();
            if(!_loc5_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc6_ || Boolean(_loc1_))
                  {
                     this._dataIsDirty = false;
                  }
               }
               §§goto(addr132);
            }
         }
         _loc1_ = new ArrayCollection();
         for each(_loc2_ in this._data.professionalSlots)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               _loc1_.addItem(_loc2_);
            }
         }
         if(_loc6_)
         {
            this.professionalList.dataProvider = _loc1_;
            if(!_loc5_)
            {
               this.professionalAmount.text = this._data.flavourText;
               if(_loc6_)
               {
               }
               addr123:
               this.headerComponent.icon = new BriskDynaVo(this._data.headerIconLib,this._data.headerIconImg);
               addr121:
            }
            §§push(this.headerComponent);
            if(_loc6_ || Boolean(this))
            {
               §§pop().label = this._data.headerText;
               if(!_loc5_)
               {
                  §§goto(addr121);
               }
            }
            §§goto(addr123);
         }
         addr132:
      }
      
      private function _DepartmentSlotComponent_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 94;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.label = "";
         if(!_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.headerComponent = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         addr84:
         return _loc1_;
      }
      
      private function _DepartmentSlotComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "professionalAmount";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.text = "";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               _loc1_.id = "professionalAmount";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr94);
            }
            addr88:
            BindingManager.executeBindings(this,"professionalAmount",this.professionalAmount);
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr94);
            }
         }
         this.professionalAmount = _loc1_;
         if(_loc2_)
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      private function _DepartmentSlotComponent_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            addr96:
            this.professionalList = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr106:
               BindingManager.executeBindings(this,"professionalList",this.professionalList);
            }
            §§goto(addr112);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._DepartmentSlotComponent_ClassFactory1_c();
            if(_loc3_)
            {
            }
            addr64:
            _loc1_.id = "professionalList";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr79:
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr112:
                  return _loc1_;
               }
               §§goto(addr96);
            }
            §§goto(addr106);
         }
         _loc1_.setStyle("skinClass",SpecialistSlotListSkin);
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr64);
         }
         §§goto(addr79);
      }
      
      private function _DepartmentSlotComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = DepartmentSlotItemrenderer;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : HeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1449269008headerComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1449269008headerComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalAmount() : LocaLabel
      {
         return this._317481311professionalAmount;
      }
      
      public function set professionalAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._317481311professionalAmount;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._317481311professionalAmount = param1;
                  if(_loc4_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalAmount",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr42);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalList() : List
      {
         return this._1795991707professionalList;
      }
      
      public function set professionalList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1795991707professionalList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalList",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1795991707professionalList = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
   }
}

