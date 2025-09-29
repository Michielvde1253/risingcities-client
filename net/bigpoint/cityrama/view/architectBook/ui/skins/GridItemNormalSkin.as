package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class GridItemNormalSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _292147534costGroup:Group;
      
      private var _1004941354currencyIcon:BriskImageDynaLib;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var _1177829717stickyTape:BriskMCDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemNormalSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 120;
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               addr49:
               this.mxmlContent = [this._GridItemNormalSkin_Group1_c(),this._GridItemNormalSkin_BriskImageDynaLib6_i()];
               if(_loc2_)
               {
               }
               §§goto(addr70);
            }
            this.currentState = "up";
            if(!_loc1_)
            {
               §§goto(addr70);
            }
            addr70:
            this.addEventListener("creationComplete",this.___GridItemNormalSkin_SparkSkin1_creationComplete);
            if(!_loc1_)
            {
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
               addr77:
            }
            return;
         }
         this.height = 150;
         if(_loc2_)
         {
            §§goto(addr49);
         }
         §§goto(addr77);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(this))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":2204858,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(_loc2_ || Boolean(param1))
            {
               TweenMax.to(this.image,0,{"glowFilter":{
                  "color":11462643,
                  "alpha":1,
                  "blurX":2,
                  "blurY":2,
                  "strength":20
               }});
               if(_loc2_)
               {
                  §§push(this.backgroundPrint);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr166:
                     §§push("architect_blueprint1_small");
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!(_loc3_ && _loc3_))
                        {
                           addr184:
                           §§push(this.hostComponent);
                           if(_loc2_)
                           {
                              addr185:
                              §§push(§§pop().itemIndex);
                              if(_loc2_ || Boolean(param1))
                              {
                                 §§push(1);
                                 if(_loc2_)
                                 {
                                    if(§§pop() > §§pop())
                                    {
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                 }
                                 addr130:
                                 §§push(§§pop() % §§pop());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(0);
                                    if(_loc2_ || _loc2_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc2_ || Boolean(param1))
                                          {
                                          }
                                          addr181:
                                       }
                                       else
                                       {
                                          §§push(this.hostComponent);
                                       }
                                    }
                                    addr188:
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr199:
                                          this.backgroundPrint.dynaBmpSourceName = "architect_blueprint2_small";
                                          addr196:
                                       }
                                    }
                                 }
                                 addr187:
                                 §§goto(addr188);
                                 §§push(0);
                              }
                              §§goto(addr187);
                              §§push(§§pop() % 2);
                           }
                           §§goto(addr185);
                           §§push(§§pop().itemIndex);
                        }
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr181);
                     }
                     else
                     {
                        §§goto(addr196);
                     }
                  }
                  addr158:
                  §§push("architect_blueprint3_small");
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr166);
                  }
                  §§goto(addr199);
               }
               §§push(this.hostComponent);
               if(_loc2_)
               {
                  §§push(§§pop().itemIndex);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(3);
                     if(_loc2_)
                     {
                        §§goto(addr130);
                     }
                  }
                  §§goto(addr185);
               }
               §§goto(addr184);
            }
            return;
         }
         §§push(this.backgroundPrint);
         if(!_loc3_)
         {
            §§goto(addr158);
         }
         §§goto(addr199);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this.costGroup)
               {
                  if(_loc2_)
                  {
                     §§push(this.hostComponent);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(§§pop().showPrice);
                        if(!_loc1_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                              }
                              addr147:
                           }
                           else
                           {
                              this.costGroup.includeInLayout = false;
                              if(_loc2_)
                              {
                              }
                           }
                           addr82:
                           §§push(this.infoIcon);
                           if(!(_loc1_ && _loc2_))
                           {
                              if(§§pop())
                              {
                                 addr105:
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push(this.hostComponent);
                                 }
                                 §§push(this.infoIcon);
                                 if(_loc1_)
                                 {
                                 }
                                 addr152:
                                 §§push(false);
                                 if(!_loc1_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(!_loc1_)
                                    {
                                       addr158:
                                       §§push(this.infoIcon);
                                       §§push(false);
                                    }
                                 }
                                 §§pop().visible = §§pop();
                              }
                           }
                           §§push(true);
                           if(_loc2_ || _loc2_)
                           {
                              §§pop().includeInLayout = §§pop();
                              if(_loc2_)
                              {
                                 addr120:
                                 §§push(this.infoIcon);
                                 if(!_loc1_)
                                 {
                                    §§push(true);
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc1_ && Boolean(this))
                                       {
                                          §§goto(addr158);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr152);
                                 }
                              }
                              §§goto(addr147);
                           }
                           §§goto(addr152);
                        }
                        addr102:
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              §§goto(addr105);
                           }
                           §§goto(addr147);
                        }
                        else
                        {
                           §§push(this.infoIcon);
                           if(!_loc1_)
                           {
                              §§goto(addr105);
                           }
                        }
                        §§goto(addr158);
                     }
                     §§goto(addr102);
                     §§push(§§pop().showInfoIcon);
                  }
                  this.costGroup.visible = false;
                  if(!_loc1_)
                  {
                     §§goto(addr82);
                  }
                  §§goto(addr105);
               }
               return;
            }
            addr51:
            this.costGroup.visible = true;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr82);
            }
            §§goto(addr105);
         }
         this.costGroup.includeInLayout = true;
         if(!_loc1_)
         {
            §§goto(addr51);
         }
         §§goto(addr120);
      }
      
      private function _GridItemNormalSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._GridItemNormalSkin_Group2_i(),this._GridItemNormalSkin_BriskImageDynaLib3_i(),this._GridItemNormalSkin_BriskImageDynaLib4_i(),this._GridItemNormalSkin_BriskImageDynaLib5_i(),this._GridItemNormalSkin_BriskMCDynaLib1_i()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr88);
            }
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.bottom = 2;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._GridItemNormalSkin_BriskImageDynaLib1_c(),this._GridItemNormalSkin_BriskImageDynaLib2_i(),this._GridItemNormalSkin_LocaLabel1_i()];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "costGroup";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc2_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         this.costGroup = _loc1_;
         if(_loc2_)
         {
            addr89:
            BindingManager.executeBindings(this,"costGroup",this.costGroup);
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc3_)
               {
               }
            }
            _loc1_.dynaBmpSourceName = "architect_postit_price_slightlyLarger";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr79);
            }
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.bottom = 6;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.left = 5;
         if(_loc3_ || _loc2_)
         {
            addr42:
            _loc1_.id = "currencyIcon";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr85);
               }
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               addr69:
               this.currencyIcon = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"currencyIcon",this.currencyIcon);
               }
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottom = 8;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = 8;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr88:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr93:
                     this.itemLabel = _loc1_;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
               }
            }
            §§goto(addr109);
         }
         _loc1_.text = "00.000.000";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "itemLabel";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr88);
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr88);
         }
         addr109:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 6;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.id = "backgroundPrint";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr84:
                  this.backgroundPrint = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr94:
                     BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr84);
         }
         §§goto(addr94);
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = -12;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "image";
                  if(!(_loc3_ && Boolean(_loc1_)))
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
                     this.image = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
         }
         BindingManager.executeBindings(this,"image",this.image);
         addr94:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.bottom = 43;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.right = 15;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr88:
                  this.infoIcon = _loc1_;
                  if(!_loc3_)
                  {
                     addr93:
                     BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
                  }
                  §§goto(addr99);
               }
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr99:
                  return _loc1_;
               }
               §§goto(addr88);
            }
            _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
            if(_loc3_)
            {
            }
            §§goto(addr93);
         }
         _loc1_.id = "infoIcon";
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr93);
      }
      
      private function _GridItemNormalSkin_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "stickyTape";
                  if(!_loc3_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            §§goto(addr93);
         }
         this.stickyTape = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"stickyTape",this.stickyTape);
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
            }
            _loc1_.visible = false;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "new_icon";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr124);
            }
            §§goto(addr109);
         }
         _loc1_.id = "newIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr109);
               }
            }
            §§goto(addr119);
         }
         addr109:
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr119:
            this.newIcon = _loc1_;
            if(_loc3_)
            {
               addr124:
               BindingManager.executeBindings(this,"newIcon",this.newIcon);
            }
         }
         return _loc1_;
      }
      
      public function ___GridItemNormalSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundPrint() : BriskImageDynaLib
      {
         return this._1299216927backgroundPrint;
      }
      
      public function set backgroundPrint(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1299216927backgroundPrint;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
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
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : Group
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._292147534costGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._292147534costGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyIcon() : BriskImageDynaLib
      {
         return this._1004941354currencyIcon;
      }
      
      public function set currencyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1004941354currencyIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1004941354currencyIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyIcon",_loc2_,param1));
            }
         }
         addr50:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._100313435image = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._177606215infoIcon = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get newIcon() : BriskImageDynaLib
      {
         return this._1844873785newIcon;
      }
      
      public function set newIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844873785newIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1844873785newIcon = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get stickyTape() : BriskMCDynaLib
      {
         return this._1177829717stickyTape;
      }
      
      public function set stickyTape(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177829717stickyTape;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1177829717stickyTape = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stickyTape",_loc2_,param1));
                        }
                     }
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr73:
      }
   }
}

