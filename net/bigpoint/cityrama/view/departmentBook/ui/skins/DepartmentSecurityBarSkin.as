package net.bigpoint.cityrama.view.departmentBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.DepartmentSecurityBarComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.SecurityBarPartComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.SecurityGradeComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class DepartmentSecurityBarSkin extends SparkSkin implements IStateClient2
   {
      private var _453556521departmentImage:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1724029514partComponent:SecurityBarPartComponent;
      
      private var _1043845478securityGrade1:SecurityGradeComponent;
      
      private var _1043845477securityGrade2:SecurityGradeComponent;
      
      private var _1043845476securityGrade3:SecurityGradeComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:DepartmentSecurityBarComponent;
      
      public function DepartmentSecurityBarSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr83);
            }
         }
         this.mxmlContent = [this._DepartmentSecurityBarSkin_StickyNoteComponent1_c(),this._DepartmentSecurityBarSkin_Group1_c(),this._DepartmentSecurityBarSkin_Group3_c(),this._DepartmentSecurityBarSkin_Group4_c()];
         if(!_loc1_)
         {
            this.currentState = "normal";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr83);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr83:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            §§goto(addr61);
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _DepartmentSecurityBarSkin_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.tapeRight = true;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.tapeLeft = true;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.styleName = "blue";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
            addr66:
            _loc1_.height = 80;
            if(!_loc3_)
            {
               _loc1_.bottom = -6;
               addr71:
               if(_loc2_)
               {
                  addr83:
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     addr88:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr98:
                           _loc1_.document = this;
                        }
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr98);
            }
            §§goto(addr88);
         }
         _loc1_.width = 526;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr71);
      }
      
      private function _DepartmentSecurityBarSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.right = 34;
            if(_loc3_)
            {
               _loc1_.left = 10;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr61);
                  }
               }
               _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_Group2_c()];
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.document = this;
         addr61:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = 4;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_HGroup1_c(),this._DepartmentSecurityBarSkin_LocaLabel1_i(),this._DepartmentSecurityBarSkin_HGroup2_c()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.left = 10;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     addr89:
                     _loc1_.document = this;
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr89);
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_BriskImageDynaLib1_c(),this._DepartmentSecurityBarSkin_BriskImageDynaLib2_c(),this._DepartmentSecurityBarSkin_BriskImageDynaLib3_c()];
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_left";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_middle";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "bluemarker_small_right";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.left = 16;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.styleName = "departmentSecurityLabel";
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               addr76:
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
               this.labelDisplay = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr109);
            }
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            §§goto(addr109);
         }
         _loc1_.maxDisplayedLines = 1;
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "labelDisplay";
            if(_loc3_)
            {
            }
            §§goto(addr76);
         }
         addr109:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.right = 0;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_SecurityGradeComponent1_i(),this._DepartmentSecurityBarSkin_SecurityGradeComponent2_i(),this._DepartmentSecurityBarSkin_SecurityGradeComponent3_i()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_SecurityGradeComponent1_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "departmentSecurity";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "securityGrade1";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr84);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr69:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr79:
                  this.securityGrade1 = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr84);
                  }
               }
               addr84:
               BindingManager.executeBindings(this,"securityGrade1",this.securityGrade1);
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _DepartmentSecurityBarSkin_SecurityGradeComponent2_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(!_loc3_)
         {
            _loc1_.styleName = "departmentSecurity";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "securityGrade2";
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr79);
            }
         }
         this.securityGrade2 = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            BindingManager.executeBindings(this,"securityGrade2",this.securityGrade2);
         }
         addr79:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_SecurityGradeComponent3_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "departmentSecurity";
            if(!_loc3_)
            {
               _loc1_.id = "securityGrade3";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr73);
                  }
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr63:
            this.securityGrade3 = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"securityGrade3",this.securityGrade3);
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.left = 10;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_BriskImageDynaLib4_c(),this._DepartmentSecurityBarSkin_BriskImageDynaLib5_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr76);
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "batchbase_green";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 15;
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "small_badges";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.top = 2;
                     if(!_loc2_)
                     {
                        _loc1_.id = "departmentImage";
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr95);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         this.departmentImage = _loc1_;
         if(_loc3_)
         {
            addr89:
            BindingManager.executeBindings(this,"departmentImage",this.departmentImage);
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _DepartmentSecurityBarSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 12;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.left = 70;
         if(_loc3_)
         {
            _loc1_.right = 30;
            if(!_loc2_)
            {
               addr49:
               _loc1_.mxmlContent = [this._DepartmentSecurityBarSkin_SecurityBarPartComponent1_i()];
               if(!(_loc2_ && _loc3_))
               {
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr69);
               }
               _loc1_.document = this;
               addr69:
               return _loc1_;
            }
         }
         §§goto(addr61);
      }
      
      private function _DepartmentSecurityBarSkin_SecurityBarPartComponent1_i() : SecurityBarPartComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityBarPartComponent = new SecurityBarPartComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "partComponent";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr84);
                     }
                  }
               }
               this.partComponent = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr84);
            }
         }
         BindingManager.executeBindings(this,"partComponent",this.partComponent);
         addr84:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentImage() : BriskImageDynaLib
      {
         return this._453556521departmentImage;
      }
      
      public function set departmentImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._453556521departmentImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._453556521departmentImage = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentImage",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get partComponent() : SecurityBarPartComponent
      {
         return this._1724029514partComponent;
      }
      
      public function set partComponent(param1:SecurityBarPartComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1724029514partComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1724029514partComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"partComponent",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade1() : SecurityGradeComponent
      {
         return this._1043845478securityGrade1;
      }
      
      public function set securityGrade1(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845478securityGrade1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1043845478securityGrade1 = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade1",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade2() : SecurityGradeComponent
      {
         return this._1043845477securityGrade2;
      }
      
      public function set securityGrade2(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845477securityGrade2;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1043845477securityGrade2 = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade2",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade3() : SecurityGradeComponent
      {
         return this._1043845476securityGrade3;
      }
      
      public function set securityGrade3(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845476securityGrade3;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1043845476securityGrade3 = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DepartmentSecurityBarComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DepartmentSecurityBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

