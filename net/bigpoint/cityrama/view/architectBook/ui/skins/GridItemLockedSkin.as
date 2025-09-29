package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class GridItemLockedSkin extends SparkSkin implements IStateClient2
   {
      private var _292147534costGroup:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _238669838lvlLabel:LocaLabel;
      
      private var _1177829717stickyTape:BriskMCDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemLockedSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.width = 120;
                  if(_loc2_)
                  {
                  }
                  addr56:
                  this.currentState = "up";
                  if(_loc2_ || _loc1_)
                  {
                     addr73:
                     this.addEventListener("creationComplete",this.___GridItemLockedSkin_SparkSkin1_creationComplete);
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  states = [new State({
                     "name":"up",
                     "overrides":[]
                  }),new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"over",
                     "overrides":[new SetProperty().initializeFromObject({
                        "target":"infoIcon",
                        "name":"dynaBmpSourceName",
                        "value":"architect_icon_detailinfo_mouseover"
                     })]
                  }),new State({
                     "name":"down",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
            }
            return;
         }
         this.height = 150;
         if(!_loc1_)
         {
            this.mxmlContent = [this._GridItemLockedSkin_Group1_c()];
            if(_loc2_)
            {
               §§goto(addr56);
            }
         }
         §§goto(addr73);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":12565651,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(!_loc3_)
            {
               TweenMax.to(this.image,0,{
                  "colorMatrixFilter":{"saturation":0},
                  "colorTransform":{
                     "tint":14473659,
                     "tintAmount":0.74
                  }
               });
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               this.lvlLabel.text = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.level"));
               if(!(_loc2_ && _loc2_))
               {
                  if(this.costGroup)
                  {
                     addr105:
                     if(_loc1_ || _loc1_)
                     {
                        §§push(this.hostComponent);
                        if(_loc1_)
                        {
                           §§push(§§pop().showPrice);
                           if(_loc1_ || _loc1_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                 }
                                 addr74:
                                 this.costGroup.visible = true;
                                 if(_loc1_)
                                 {
                                 }
                              }
                              else
                              {
                                 this.costGroup.includeInLayout = false;
                                 if(_loc1_)
                                 {
                                 }
                              }
                              addr143:
                              §§push(this.infoIcon);
                              if(_loc1_)
                              {
                                 addr147:
                                 §§push(true);
                                 if(_loc1_ || Boolean(this))
                                 {
                                    addr155:
                                    §§pop().visible = §§pop();
                                    if(_loc2_)
                                    {
                                       addr186:
                                       §§push(this.infoIcon);
                                       §§push(false);
                                    }
                                 }
                                 else
                                 {
                                    addr178:
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc1_ || _loc1_)
                                    {
                                       §§goto(addr186);
                                    }
                                 }
                              }
                              else
                              {
                                 addr170:
                                 §§push(false);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§goto(addr178);
                                 }
                              }
                              §§pop().visible = §§pop();
                           }
                           addr120:
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this.infoIcon);
                                 if(!_loc2_)
                                 {
                                    §§push(true);
                                    if(_loc1_)
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§goto(addr143);
                                       }
                                    }
                                    §§goto(addr155);
                                 }
                                 §§goto(addr147);
                              }
                              §§goto(addr186);
                           }
                           else
                           {
                              §§push(this.infoIcon);
                              if(_loc1_)
                              {
                                 §§goto(addr170);
                              }
                           }
                           §§goto(addr186);
                        }
                        addr119:
                        §§goto(addr120);
                        §§push(§§pop().showInfoIcon);
                     }
                     §§push(this.infoIcon);
                     if(_loc1_ || _loc2_)
                     {
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§goto(addr119);
                              §§push(this.hostComponent);
                           }
                           §§goto(addr186);
                        }
                     }
                     §§goto(addr170);
                  }
                  return;
               }
            }
            this.costGroup.includeInLayout = true;
            if(_loc1_ || _loc2_)
            {
               §§goto(addr74);
            }
            §§goto(addr186);
         }
         this.costGroup.visible = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr105);
         }
         §§goto(addr143);
      }
      
      private function _GridItemLockedSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr94);
         }
         _loc1_.mxmlContent = [this._GridItemLockedSkin_Group2_i(),this._GridItemLockedSkin_BriskImageDynaLib2_c(),this._GridItemLockedSkin_BriskImageDynaLib3_i(),this._GridItemLockedSkin_BriskImageDynaLib4_i(),this._GridItemLockedSkin_BriskImageDynaLib5_c(),this._GridItemLockedSkin_BriskMCDynaLib1_i()];
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         addr94:
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.bottom = 2;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._GridItemLockedSkin_BriskImageDynaLib1_c(),this._GridItemLockedSkin_HGroup1_c()];
                  if(!_loc3_)
                  {
                     _loc1_.id = "costGroup";
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr87:
                  this.costGroup = _loc1_;
                  if(_loc2_)
                  {
                     addr92:
                     BindingManager.executeBindings(this,"costGroup",this.costGroup);
                  }
               }
               §§goto(addr98);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
               addr98:
               return _loc1_;
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr87);
         }
         §§goto(addr92);
      }
      
      private function _GridItemLockedSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaBmpSourceName = "architect_postit_price";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr66);
                  }
               }
            }
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.paddingTop = 4;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        addr88:
                        _loc1_.document = this;
                     }
                  }
               }
               _loc1_.mxmlContent = [this._GridItemLockedSkin_LocaLabel1_i(),this._GridItemLockedSkin_LocaLabel2_i()];
               if(!_loc2_)
               {
                  §§goto(addr78);
               }
               §§goto(addr88);
            }
         }
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "priceLabel";
            if(_loc3_)
            {
               _loc1_.text = "dev: LVL";
               if(!_loc2_)
               {
                  _loc1_.id = "lvlLabel";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr90);
                     }
                  }
               }
               addr79:
               this.lvlLabel = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr79);
         }
         addr84:
         BindingManager.executeBindings(this,"lvlLabel",this.lvlLabel);
         addr90:
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "levelLabel";
            if(_loc3_)
            {
               _loc1_.id = "itemLabel";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr74:
               BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
            }
            this.itemLabel = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.top = 6;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.dynaBmpSourceName = "architect_postit_blocked";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr74:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr79:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _GridItemLockedSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalCenter = -12;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc2_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"image",this.image);
            }
            _loc1_.id = "image";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.image = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr89);
               }
            }
         }
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottom = 43;
               if(_loc2_)
               {
                  _loc1_.right = 15;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
                     if(_loc2_)
                     {
                        _loc1_.id = "infoIcon";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr83:
                  this.infoIcon = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _GridItemLockedSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = -12;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalCenter = -2;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr82);
               }
            }
            _loc1_.dynaBmpSourceName = "architect_icon_blocked";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr82);
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _GridItemLockedSkin_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr98:
                     BindingManager.executeBindings(this,"stickyTape",this.stickyTape);
                  }
                  this.stickyTape = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr98);
                  }
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "stickyTape";
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr61);
               }
            }
            §§goto(addr98);
         }
         return _loc1_;
      }
      
      public function ___GridItemLockedSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : Group
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._292147534costGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._292147534costGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100313435image;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._100313435image = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177606215infoIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._177606215infoIcon = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2135689121itemLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get lvlLabel() : LocaLabel
      {
         return this._238669838lvlLabel;
      }
      
      public function set lvlLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._238669838lvlLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._238669838lvlLabel = param1;
                  if(_loc3_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lvlLabel",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get stickyTape() : BriskMCDynaLib
      {
         return this._1177829717stickyTape;
      }
      
      public function set stickyTape(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177829717stickyTape;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1177829717stickyTape = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stickyTape",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : GridItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

