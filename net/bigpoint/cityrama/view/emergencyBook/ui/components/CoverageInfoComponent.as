package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayList;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.GradeVo;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.SeparatorList;
   import net.bigpoint.cityrama.view.quest.ui.skin.QuestTaskListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.CheckBox;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class CoverageInfoComponent extends Group
   {
      private var _1536861091checkBox:CheckBox;
      
      private var _262377712departmentList:SeparatorList;
      
      private var _776838274emergencyHeader:HeaderComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyZoneLayerVo;
      
      private var _dataIsDirty:Boolean;
      
      public function CoverageInfoComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr58);
            }
            addr53:
            this.maxWidth = 530;
            if(_loc2_)
            {
               §§goto(addr58);
            }
            §§goto(addr65);
         }
         this.percentWidth = 100;
         if(!_loc1_)
         {
            this.percentHeight = 100;
            if(!_loc1_)
            {
               §§goto(addr53);
            }
         }
         addr58:
         this.mxmlContent = [this._CoverageInfoComponent_VGroup1_c()];
         if(_loc2_)
         {
            addr65:
            this.addEventListener("creationComplete",this.___CoverageInfoComponent_Group1_creationComplete);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyZoneLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr63:
               invalidateProperties();
            }
            §§goto(addr65);
         }
         this._dataIsDirty = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr63);
         }
         addr65:
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.emergencyHeader.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.securitystep"));
            if(_loc1_)
            {
            }
            §§goto(addr53);
         }
         this.checkBox.label = ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.skiplabel"));
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:ArrayList = null;
         var _loc2_:* = null;
         var _loc3_:GradeVo = null;
         if(_loc6_)
         {
            if(this._dataIsDirty)
            {
               if(_loc6_)
               {
               }
               addr32:
               _loc1_ = new ArrayList();
               if(_loc6_)
               {
                  §§push(ResourceManager.getInstance().getString(String("rcl.emergencybook.layer"),String("rcl.emergencybook.layer.status")));
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(§§pop());
                  }
                  _loc2_ = §§pop();
               }
               for each(_loc3_ in this._data.grades)
               {
                  if(!_loc7_)
                  {
                     if(_loc3_.requiredGrade > 0)
                     {
                        if(_loc6_ || Boolean(_loc1_))
                        {
                           _loc1_.addItem(_loc3_);
                        }
                     }
                  }
               }
               if(!_loc7_)
               {
                  §§push(this.departmentList);
                  if(!(_loc7_ && Boolean(_loc1_)))
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§push(this.departmentList);
                        }
                     }
                  }
                  §§pop().dataProvider = _loc1_;
               }
            }
            return;
         }
         this._dataIsDirty = false;
         §§goto(addr32);
      }
      
      private function _CoverageInfoComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr99:
            _loc1_.document = this;
            §§goto(addr102);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.paddingLeft = 30;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingRight = 10;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.mxmlContent = [this._CoverageInfoComponent_CheckBox1_i(),this._CoverageInfoComponent_HeaderComponent1_i(),this._CoverageInfoComponent_SeparatorList1_i()];
            if(!(_loc3_ && _loc3_))
            {
               addr89:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr102);
            }
            addr102:
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      private function _CoverageInfoComponent_CheckBox1_i() : CheckBox
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CheckBox = new CheckBox();
         if(!_loc3_)
         {
            _loc1_.styleName = "emergencySkipBox";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "checkBox";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
            this.checkBox = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"checkBox",this.checkBox);
         addr84:
         return _loc1_;
      }
      
      private function _CoverageInfoComponent_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.label = "DEV:COVERAGE INFO";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "emergencyHeader";
                  if(_loc2_)
                  {
                  }
                  addr59:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr64:
                     this.emergencyHeader = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
            addr69:
            BindingManager.executeBindings(this,"emergencyHeader",this.emergencyHeader);
            addr75:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _CoverageInfoComponent_SeparatorList1_i() : SeparatorList
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SeparatorList = new SeparatorList();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.itemRenderer = this._CoverageInfoComponent_ClassFactory1_c();
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr112);
            }
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.setStyle("skinClass",QuestTaskListSkin);
               if(_loc2_ && Boolean(this))
               {
               }
               addr91:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr101:
                  this.departmentList = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr112);
               }
            }
            _loc1_.id = "departmentList";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr112);
               }
               §§goto(addr101);
            }
            §§goto(addr91);
         }
         BindingManager.executeBindings(this,"departmentList",this.departmentList);
         addr112:
         return _loc1_;
      }
      
      private function _CoverageInfoComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || _loc3_)
         {
            _loc1_.generator = DepartmentTaskItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___CoverageInfoComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get checkBox() : CheckBox
      {
         return this._1536861091checkBox;
      }
      
      public function set checkBox(param1:CheckBox) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1536861091checkBox;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1536861091checkBox = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkBox",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentList() : SeparatorList
      {
         return this._262377712departmentList;
      }
      
      public function set departmentList(param1:SeparatorList) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._262377712departmentList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._262377712departmentList = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentList",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyHeader() : HeaderComponent
      {
         return this._776838274emergencyHeader;
      }
      
      public function set emergencyHeader(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._776838274emergencyHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._776838274emergencyHeader = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyHeader",_loc2_,param1));
         addr67:
      }
   }
}

