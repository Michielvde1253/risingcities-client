package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class ImprovementSlotExpiredSkin extends SparkSkin implements IStateClient2
   {
      private var _123224208_ImprovementSlotExpiredSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _404288315_ImprovementSlotExpiredSkin_Group2:Group;
      
      private var _1051917889expiredProgressBar:SlimProgressBarComponent;
      
      private var _361121306improBadge:BriskImageDynaLib;
      
      private var _1926122798improBg:BriskImageDynaLib;
      
      private var _1429205699improvementGfx:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _1234516103progressBarGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ImprovementSlotComponent;
      
      public function ImprovementSlotExpiredSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.mxmlContent = [this._ImprovementSlotExpiredSkin_Group1_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr231);
               }
            }
            this.currentState = "normal";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr231);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"highlight",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_Group2",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":1
            })]
         }),new State({
            "name":"highlightOver",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_Group2",
               "name":"alpha",
               "value":0.5
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":0.5
            })]
         }),new State({
            "name":"down",
            "overrides":[]
         }),new State({
            "name":"over",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"infoIcon",
               "name":"dynaBmpSourceName",
               "value":"icon_info_over"
            })]
         }),new State({
            "name":"up",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_red"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotExpiredSkin_Group2",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":1
            })]
         })];
         addr231:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleGfxCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.improvementGfx);
            if(_loc2_)
            {
               §§goto(addr65);
            }
            §§pop().alpha = 0.7;
            if(_loc1_)
            {
            }
            §§goto(addr65);
         }
         TweenMax.to(this.improvementGfx,0,{"colorMatrixFilter":{
            "amount":1,
            "saturation":0
         }});
         addr65:
         if(§§pop())
         {
            if(_loc2_ || _loc1_)
            {
               §§push(this.improvementGfx);
            }
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(currentState == "highlight");
            if(_loc4_)
            {
               §§push(§§pop());
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc4_ || _loc3_)
                     {
                        §§pop();
                        addr67:
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(param1);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push("over");
                              if(_loc4_ || param2)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 addr111:
                                 §§pop();
                                 if(!_loc3_)
                                 {
                                    addr164:
                                    §§push(currentState == "highlightOver");
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       addr124:
                                       §§push(§§pop());
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          addr168:
                                          param1 = "highlight";
                                          addr167:
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr175);
                                       }
                                    }
                                 }
                              }
                              addr143:
                              §§push(§§pop() == §§pop());
                              if(!_loc3_)
                              {
                                 addr153:
                                 if(§§pop())
                                 {
                                    if(_loc4_ || Boolean(this))
                                    {
                                       addr161:
                                       §§push(this.hostComponent.highlight);
                                    }
                                    addr175:
                                    return;
                                 }
                              }
                              §§goto(addr164);
                           }
                           addr142:
                           §§goto(addr143);
                           §§push("up");
                        }
                        §§push("highlightOver");
                        if(!_loc3_)
                        {
                           param1 = §§pop();
                           if(_loc4_ || Boolean(param1))
                           {
                              addr85:
                              §§push(currentState == "highlight");
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(§§pop());
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc4_ || _loc3_)
                                       {
                                       }
                                       §§goto(addr153);
                                    }
                                    §§goto(addr124);
                                 }
                              }
                              §§goto(addr111);
                           }
                           §§goto(addr164);
                        }
                        §§goto(addr168);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc3_ && param2))
                  {
                     §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr142);
                        §§push(param1);
                     }
                     §§goto(addr161);
                  }
                  §§goto(addr164);
               }
               §§goto(addr153);
            }
            if(§§pop())
            {
               if(_loc4_)
               {
                  §§goto(addr67);
               }
               §§goto(addr167);
            }
            §§goto(addr85);
         }
         super.setCurrentState(param1,param2);
         §§goto(addr168);
      }
      
      private function _ImprovementSlotExpiredSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 138;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 138;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._ImprovementSlotExpiredSkin_BriskImageDynaLib1_i(),this._ImprovementSlotExpiredSkin_VGroup1_c()];
         if(!_loc2_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr73:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "slot_red";
               if(!_loc3_)
               {
                  _loc1_.id = "_ImprovementSlotExpiredSkin_BriskImageDynaLib1";
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr78:
               BindingManager.executeBindings(this,"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",this._ImprovementSlotExpiredSkin_BriskImageDynaLib1);
            }
            this._ImprovementSlotExpiredSkin_BriskImageDynaLib1 = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotExpiredSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.gap = 0;
                     if(!_loc3_)
                     {
                        _loc1_.paddingTop = 8;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr110);
               }
               §§goto(addr107);
            }
            §§goto(addr97);
         }
         _loc1_.verticalCenter = -3;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ImprovementSlotExpiredSkin_Group2_i(),this._ImprovementSlotExpiredSkin_HGroup2_i()];
            if(_loc2_ || _loc3_)
            {
               addr97:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr107:
                     _loc1_.document = this;
                     §§goto(addr110);
                  }
               }
               §§goto(addr110);
            }
         }
         addr110:
         return _loc1_;
      }
      
      private function _ImprovementSlotExpiredSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ImprovementSlotExpiredSkin_BriskImageDynaLib2_i(),this._ImprovementSlotExpiredSkin_HGroup1_c(),this._ImprovementSlotExpiredSkin_BriskImageDynaLib4_i(),this._ImprovementSlotExpiredSkin_BriskImageDynaLib5_i(),this._ImprovementSlotExpiredSkin_BriskImageDynaLib6_c()];
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "_ImprovementSlotExpiredSkin_Group2";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr88);
         }
         this._ImprovementSlotExpiredSkin_Group2 = _loc1_;
         if(_loc2_)
         {
            addr88:
            BindingManager.executeBindings(this,"_ImprovementSlotExpiredSkin_Group2",this._ImprovementSlotExpiredSkin_Group2);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(!_loc3_)
               {
                  _loc1_.id = "improBg";
                  if(_loc2_)
                  {
                  }
               }
            }
            addr73:
            this.improBg = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"improBg",this.improBg);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr89:
               return _loc1_;
            }
         }
         §§goto(addr73);
      }
      
      private function _ImprovementSlotExpiredSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 118;
            if(_loc2_ || _loc2_)
            {
               _loc1_.width = 118;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._ImprovementSlotExpiredSkin_BriskImageDynaLib3_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               §§goto(addr85);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr85:
               _loc1_.document = this;
               §§goto(addr88);
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_improvements_small";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "improvement_small_100000";
               if(_loc2_)
               {
               }
               addr49:
               _loc1_.id = "improvementGfx";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr91:
                     BindingManager.executeBindings(this,"improvementGfx",this.improvementGfx);
                  }
                  addr81:
                  this.improvementGfx = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr91);
                  }
               }
            }
            _loc1_.addEventListener("creationComplete",this.__improvementGfx_creationComplete);
            if(!_loc2_)
            {
               §§goto(addr49);
            }
            §§goto(addr81);
         }
         return _loc1_;
      }
      
      public function __improvementGfx_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleGfxCreationComplete();
         }
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.left = 3;
               if(_loc2_)
               {
               }
               addr41:
               _loc1_.id = "improBadge";
               if(_loc2_)
               {
                  addr46:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr68);
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            BindingManager.executeBindings(this,"improBadge",this.improBadge);
            addr68:
            this.improBadge = _loc1_;
            if(_loc2_)
            {
            }
            return _loc1_;
         }
         _loc1_.dynaBmpSourceName = "hip_badge_common_small";
         if(!_loc3_)
         {
            §§goto(addr41);
         }
         §§goto(addr46);
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_info";
               if(!_loc2_)
               {
                  _loc1_.bottom = 9;
                  if(_loc2_)
                  {
                  }
                  addr79:
                  this.infoIcon = _loc1_;
                  if(!_loc2_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
                  }
               }
               _loc1_.right = 9;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr90);
         }
         _loc1_.id = "infoIcon";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr84);
               }
               addr90:
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _ImprovementSlotExpiredSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "delete_indicator";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = -9;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               _loc1_.top = -4;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementSlotExpiredSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.width = 118;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.includeInLayout = true;
                     if(!_loc3_)
                     {
                        _loc1_.visible = true;
                        if(_loc2_)
                        {
                        }
                        addr95:
                        this.progressBarGroup = _loc1_;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           addr105:
                           BindingManager.executeBindings(this,"progressBarGroup",this.progressBarGroup);
                        }
                     }
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr105);
                  }
                  §§goto(addr95);
               }
               §§goto(addr111);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr95);
            }
            addr111:
            return _loc1_;
         }
         _loc1_.height = 12;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementSlotExpiredSkin_SlimProgressBarComponent1_i()];
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "progressBarGroup";
               if(_loc2_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr95);
         }
         §§goto(addr105);
      }
      
      private function _ImprovementSlotExpiredSkin_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(!_loc2_)
         {
            _loc1_.width = 116;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr47);
         }
         _loc1_.tint = 16479295;
         if(!_loc2_)
         {
            _loc1_.progress = 0.1;
            if(_loc3_)
            {
               addr47:
               _loc1_.id = "expiredProgressBar";
               if(!(_loc2_ && _loc3_))
               {
                  addr57:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr94);
                  }
                  §§goto(addr84);
               }
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr84:
                  this.expiredProgressBar = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr94);
               }
               addr94:
               BindingManager.executeBindings(this,"expiredProgressBar",this.expiredProgressBar);
               return _loc1_;
            }
         }
         §§goto(addr57);
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementSlotExpiredSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._123224208_ImprovementSlotExpiredSkin_BriskImageDynaLib1;
      }
      
      public function set _ImprovementSlotExpiredSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._123224208_ImprovementSlotExpiredSkin_BriskImageDynaLib1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._123224208_ImprovementSlotExpiredSkin_BriskImageDynaLib1 = param1;
                  if(_loc3_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementSlotExpiredSkin_BriskImageDynaLib1",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr43);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementSlotExpiredSkin_Group2() : Group
      {
         return this._404288315_ImprovementSlotExpiredSkin_Group2;
      }
      
      public function set _ImprovementSlotExpiredSkin_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._404288315_ImprovementSlotExpiredSkin_Group2;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._404288315_ImprovementSlotExpiredSkin_Group2 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementSlotExpiredSkin_Group2",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get expiredProgressBar() : SlimProgressBarComponent
      {
         return this._1051917889expiredProgressBar;
      }
      
      public function set expiredProgressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1051917889expiredProgressBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1051917889expiredProgressBar = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"expiredProgressBar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get improBadge() : BriskImageDynaLib
      {
         return this._361121306improBadge;
      }
      
      public function set improBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._361121306improBadge;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._361121306improBadge = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBadge",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get improBg() : BriskImageDynaLib
      {
         return this._1926122798improBg;
      }
      
      public function set improBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1926122798improBg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1926122798improBg = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBg",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementGfx() : BriskImageDynaLib
      {
         return this._1429205699improvementGfx;
      }
      
      public function set improvementGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1429205699improvementGfx;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1429205699improvementGfx = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGfx",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177606215infoIcon;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._177606215infoIcon = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarGroup() : HGroup
      {
         return this._1234516103progressBarGroup;
      }
      
      public function set progressBarGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1234516103progressBarGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1234516103progressBarGroup = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ImprovementSlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr63:
      }
   }
}

