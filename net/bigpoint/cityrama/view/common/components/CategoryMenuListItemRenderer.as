package net.bigpoint.cityrama.view.common.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.common.vo.CategoryMenuListVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class CategoryMenuListItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _908477250_CategoryMenuListItemRenderer_BlueBarComponent1:BlueBarComponent;
      
      private var _425901719categoryIcon:BriskImageDynaLib;
      
      private var _320749718categoryLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CategoryMenuListVo;
      
      private var _isDirty:Boolean;
      
      private var _currentState:String;
      
      public function CategoryMenuListItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ && Boolean(this))
               {
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_CategoryMenuListItemRenderer_BlueBarComponent1",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"categoryLabel",
                     "name":"styleName",
                     "value":"professionalCharacteristicsLabel"
                  })]
               }),new State({
                  "name":"selected",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_CategoryMenuListItemRenderer_BlueBarComponent1",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"categoryLabel",
                     "name":"styleName",
                     "value":"departmentSecurityLabel"
                  })]
               }),new State({
                  "name":"overAndSelected",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_CategoryMenuListItemRenderer_BlueBarComponent1",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"categoryLabel",
                     "name":"styleName",
                     "value":"departmentSecurityLabel"
                  })]
               }),new State({
                  "name":"over",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_CategoryMenuListItemRenderer_BlueBarComponent1",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"categoryLabel",
                     "name":"styleName",
                     "value":"departmentSecurityLabel"
                  })]
               }),new State({
                  "name":"inactive",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_CategoryMenuListItemRenderer_BlueBarComponent1",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"categoryLabel",
                     "name":"styleName",
                     "value":"disabledLabel"
                  })]
               })];
               addr232:
               return;
               addr80:
            }
            addr54:
            this.mxmlContent = [this._CategoryMenuListItemRenderer_VGroup1_c()];
            if(_loc2_)
            {
               this.currentState = "normal";
               if(_loc2_)
               {
                  this.addEventListener("rollOver",this.___CategoryMenuListItemRenderer_ItemRenderer1_rollOver);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr232);
               }
            }
            this.addEventListener("rollOut",this.___CategoryMenuListItemRenderer_ItemRenderer1_rollOut);
            if(!_loc1_)
            {
               §§goto(addr80);
            }
            §§goto(addr232);
         }
         this.autoDrawBackground = false;
         if(!_loc1_)
         {
            this.percentWidth = 100;
            if(!(_loc1_ && _loc2_))
            {
               this.percentHeight = 100;
               if(_loc2_)
               {
                  §§goto(addr54);
               }
            }
            §§goto(addr54);
         }
         §§goto(addr232);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr45);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         addr45:
         this.__moduleFactoryInitialized = true;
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
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.commitProperties();
            addr174:
            if(_loc3_ || _loc2_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._isDirty);
                              if(_loc2_ && _loc1_)
                              {
                              }
                           }
                           §§goto(addr178);
                        }
                        addr123:
                        if(§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              addr131:
                              this.mouseEnabled = this.mouseChildren = false;
                              if(!_loc2_)
                              {
                                 §§push(this.categoryIcon);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push("gui_popups_goodRebuyPopup");
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc3_ || _loc2_)
                                       {
                                       }
                                    }
                                    addr177:
                                    §§pop().dynaBmpSourceName = §§pop();
                                 }
                                 addr176:
                                 §§goto(addr177);
                                 §§push("locked_category_icon");
                              }
                           }
                        }
                        §§goto(addr178);
                     }
                     §§goto(addr61);
                  }
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     addr61:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        addr120:
                        §§push(this._data);
                     }
                     addr178:
                     return;
                  }
               }
               §§goto(addr123);
               §§push(§§pop().disabled);
            }
            §§goto(addr176);
            §§push(this.categoryIcon);
         }
         this._isDirty = false;
         if(!_loc2_)
         {
            this.mouseEnabled = this.mouseChildren = true;
            if(!_loc2_)
            {
               this.categoryLabel.text = this._data.categoryName;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr131);
            }
            §§push(this.categoryIcon);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().briskDynaVo = this._data.categoryIcon;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr120);
               }
            }
            §§goto(addr176);
         }
         §§goto(addr174);
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.data = param1;
            if(_loc3_ || _loc3_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     this._data = param1 as CategoryMenuListVo;
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr75);
         }
         this._isDirty = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            addr75:
            this.determineCurrentState();
            if(_loc3_)
            {
               addr79:
               invalidateProperties();
            }
            addr81:
            return;
         }
         §§goto(addr79);
      }
      
      private function determineCurrentState() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._data);
            if(!_loc1_)
            {
               §§goto(addr77);
            }
            if(§§pop().disabled)
            {
               if(_loc2_ || _loc2_)
               {
               }
               addr68:
               this.setCurrentState("normal");
               if(_loc2_)
               {
                  addr73:
               }
            }
            else if(!selected)
            {
               if(_loc2_)
               {
                  §§goto(addr68);
               }
               §§goto(addr73);
            }
            else
            {
               this.setCurrentState("selected");
            }
            §§goto(addr77);
         }
         this.setCurrentState("inactive");
         if(!(_loc2_ || _loc2_))
         {
            §§goto(addr68);
         }
         addr77:
         if(§§pop())
         {
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._data);
            }
         }
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this._currentState);
            if(!_loc3_)
            {
               §§push("inactive");
               if(_loc2_ || _loc2_)
               {
                  if(§§pop() != §§pop())
                  {
                     if(!_loc3_)
                     {
                        if(param1)
                        {
                           if(!_loc3_)
                           {
                              §§push(this.getCurrentRendererState());
                              if(!_loc3_)
                              {
                                 §§push("over");
                                 if(!(_loc3_ && param1))
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc3_ && Boolean(this))
                                       {
                                          addr92:
                                          this._currentState = "selected";
                                          if(_loc2_)
                                          {
                                             addr127:
                                             addr97:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.getCurrentRendererState());
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       addr101:
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc2_)
                                          {
                                             this._currentState = "over";
                                             if(_loc3_ && _loc3_)
                                             {
                                             }
                                          }
                                          §§goto(addr127);
                                       }
                                       else
                                       {
                                          this._currentState = "normal";
                                          if(!_loc3_)
                                          {
                                             §§goto(addr127);
                                          }
                                       }
                                    }
                                    addr133:
                                    super.selected = param1;
                                 }
                              }
                           }
                           addr71:
                           §§goto(addr97);
                        }
                        else
                        {
                           §§push(this.getCurrentRendererState());
                        }
                        §§goto(addr101);
                        §§push("overAndSelected");
                     }
                  }
                  else
                  {
                     this._currentState = "overAndSelected";
                     if(_loc2_)
                     {
                        §§goto(addr133);
                     }
                  }
                  §§goto(addr136);
               }
               addr84:
               if(§§pop() == §§pop())
               {
                  if(!(_loc3_ && param1))
                  {
                     §§goto(addr92);
                  }
                  §§goto(addr136);
               }
               §§goto(addr127);
            }
            §§push("normal");
            if(!_loc3_)
            {
               §§goto(addr84);
            }
            else
            {
               §§goto(addr101);
            }
         }
         this._currentState = "overAndSelected";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr71);
         }
         addr136:
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            this._currentState = param1;
            if(_loc4_)
            {
               super.setCurrentState(param1,param2);
            }
         }
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._currentState);
            if(!_loc1_)
            {
               if(§§pop() != "")
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               return super.getCurrentRendererState();
            }
            §§goto(addr43);
         }
         addr43:
         this._currentState;
         return §§pop();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.setCurrentState("over",false);
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!selected)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr41);
         }
         this.setCurrentState("normal",false);
         addr41:
      }
      
      private function _CategoryMenuListItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.gap = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.paddingRight = 2;
                  if(!_loc3_)
                  {
                     _loc1_.paddingLeft = 0;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
               _loc1_.mxmlContent = [this._CategoryMenuListItemRenderer_Group1_c(),this._CategoryMenuListItemRenderer_BriskImageDynaLib2_c()];
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr82:
               _loc1_.document = this;
               §§goto(addr85);
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _CategoryMenuListItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._CategoryMenuListItemRenderer_BlueBarComponent1_i(),this._CategoryMenuListItemRenderer_HGroup1_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr82);
            }
         }
         addr82:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CategoryMenuListItemRenderer_BlueBarComponent1_i() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "_CategoryMenuListItemRenderer_BlueBarComponent1";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr69:
               this._CategoryMenuListItemRenderer_BlueBarComponent1 = _loc1_;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr85);
            }
            BindingManager.executeBindings(this,"_CategoryMenuListItemRenderer_BlueBarComponent1",this._CategoryMenuListItemRenderer_BlueBarComponent1);
            §§goto(addr85);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr69);
         }
         addr85:
         return _loc1_;
      }
      
      private function _CategoryMenuListItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.horizontalAlign = "left";
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               addr46:
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._CategoryMenuListItemRenderer_HGroup2_c(),this._CategoryMenuListItemRenderer_LocaLabel1_i()];
                  addr56:
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr77:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
               return _loc1_;
            }
            §§goto(addr56);
         }
         §§goto(addr77);
      }
      
      private function _CategoryMenuListItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.width = 32;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.maxWidth = 32;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.height = 27;
                  if(_loc2_)
                  {
                  }
                  addr91:
                  _loc1_.document = this;
                  §§goto(addr94);
               }
            }
            _loc1_.maxHeight = 27;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CategoryMenuListItemRenderer_BriskImageDynaLib1_i()];
               if(_loc3_ || _loc3_)
               {
               }
               addr94:
               return _loc1_;
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr91);
            }
         }
         §§goto(addr91);
      }
      
      private function _CategoryMenuListItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_)
            {
               _loc1_.id = "categoryIcon";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr59:
                  this.categoryIcon = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"categoryIcon",this.categoryIcon);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         return _loc1_;
      }
      
      private function _CategoryMenuListItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.minWidth = 1;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.setStyle("lineBreak","toFit");
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.id = "categoryLabel";
                        if(_loc2_)
                        {
                        }
                        addr85:
                        this.categoryLabel = _loc1_;
                        if(!(_loc2_ && _loc3_))
                        {
                           addr95:
                           BindingManager.executeBindings(this,"categoryLabel",this.categoryLabel);
                        }
                     }
                     return _loc1_;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr85);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr85);
         }
         §§goto(addr95);
      }
      
      private function _CategoryMenuListItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "scalable_greyline";
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr68:
               _loc1_.document = this;
               §§goto(addr71);
            }
         }
         addr71:
         return _loc1_;
      }
      
      public function ___CategoryMenuListItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___CategoryMenuListItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _CategoryMenuListItemRenderer_BlueBarComponent1() : BlueBarComponent
      {
         return this._908477250_CategoryMenuListItemRenderer_BlueBarComponent1;
      }
      
      public function set _CategoryMenuListItemRenderer_BlueBarComponent1(param1:BlueBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._908477250_CategoryMenuListItemRenderer_BlueBarComponent1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._908477250_CategoryMenuListItemRenderer_BlueBarComponent1 = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_CategoryMenuListItemRenderer_BlueBarComponent1",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryIcon() : BriskImageDynaLib
      {
         return this._425901719categoryIcon;
      }
      
      public function set categoryIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._425901719categoryIcon;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._425901719categoryIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryIcon",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryLabel() : LocaLabel
      {
         return this._320749718categoryLabel;
      }
      
      public function set categoryLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._320749718categoryLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._320749718categoryLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryLabel",_loc2_,param1));
            }
         }
      }
   }
}

