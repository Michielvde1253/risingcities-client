package net.bigpoint.cityrama.view.cityWheel.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.cityWheel.events.CityWheelItemEvent;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelRewardVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   import spark.filters.DropShadowFilter;
   import spark.filters.GlowFilter;
   
   public class CityWheelRewardItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _1332194002background:BriskImageDynaLib;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CityWheelRewardVo;
      
      private var _dataDirty:Boolean;
      
      public function CityWheelRewardItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 130;
                  if(!_loc1_)
                  {
                     this.height = 95;
                     if(!(_loc1_ && Boolean(this)))
                     {
                        this.autoDrawBackground = false;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.alpha = 1;
                  if(_loc1_ && Boolean(this))
                  {
                  }
                  addr78:
                  this.currentState = "normal";
                  if(!_loc1_)
                  {
                     this.addEventListener("rollOver",this.___CityWheelRewardItemRenderer_ItemRenderer1_rollOver);
                     if(_loc2_)
                     {
                        this.addEventListener("rollOut",this.___CityWheelRewardItemRenderer_ItemRenderer1_rollOut);
                        if(_loc2_)
                        {
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"locked",
                              "overrides":[new SetProperty().initializeFromObject({
                                 "name":"alpha",
                                 "value":0.3
                              })]
                           })];
                           addr97:
                        }
                     }
                  }
               }
            }
            this.mxmlContent = [this._CityWheelRewardItemRenderer_Group1_c()];
            if(_loc2_)
            {
               §§goto(addr78);
            }
            §§goto(addr97);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.data = param1;
            if(_loc2_ || Boolean(this))
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr71);
            }
         }
         this._dataDirty = true;
         if(_loc2_ || _loc2_)
         {
            this._data = param1 as CityWheelRewardVo;
            if(_loc2_)
            {
            }
            §§goto(addr71);
         }
         invalidateProperties();
         addr71:
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:GlowFilter = null;
         var _loc2_:DropShadowFilter = null;
         if(!(_loc4_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc4_ && _loc3_)
            {
            }
            §§push(this._data);
            if(_loc5_ || Boolean(_loc2_))
            {
               §§push(§§pop().rewardType);
               if(_loc5_)
               {
                  var _loc3_:* = §§pop();
                  if(!_loc4_)
                  {
                     §§push(ServerTagConstants.WHEEL_REWARD_JACKPOT);
                     if(_loc5_)
                     {
                        §§goto(addr255);
                     }
                     addr255:
                     §§push(_loc3_);
                     if(_loc5_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc5_)
                           {
                              §§push(0);
                              if(_loc4_ && Boolean(_loc1_))
                              {
                              }
                           }
                           §§goto(addr269);
                        }
                        else
                        {
                           §§push(ServerTagConstants.WHEEL_REWARD_HIGH);
                        }
                     }
                     if(§§pop() !== §§pop())
                     {
                        §§push(2);
                     }
                     addr269:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(this.background);
                           if(!_loc4_)
                           {
                              addr147:
                              §§push("item_background_jackpot");
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    addr201:
                                    §§push(this.background);
                                    if(!_loc4_)
                                    {
                                       §§push(this.background);
                                       if(_loc5_)
                                       {
                                          addr209:
                                          §§push(true);
                                          if(_loc5_ || Boolean(_loc1_))
                                          {
                                             §§push(§§pop());
                                             if(_loc5_ || Boolean(_loc2_))
                                             {
                                                _loc3_ = §§pop();
                                                if(!(_loc4_ && Boolean(_loc1_)))
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§push(_loc3_);
                                                      if(_loc5_)
                                                      {
                                                         if(!(_loc4_ && _loc3_))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc5_ || Boolean(_loc2_))
                                                            {
                                                               addr311:
                                                               §§push(this.icon);
                                                               if(!(_loc4_ && Boolean(_loc1_)))
                                                               {
                                                                  addr313:
                                                                  §§push(this._data);
                                                                  if(!(_loc4_ && Boolean(_loc1_)))
                                                                  {
                                                                     §§push(§§pop().iconName);
                                                                     if(_loc5_)
                                                                     {
                                                                        §§pop().dynaBmpSourceName = §§pop();
                                                                        if(_loc4_ && Boolean(_loc2_))
                                                                        {
                                                                        }
                                                                     }
                                                                     addr314:
                                                                     §§pop().dynaLibName = §§pop();
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(this._data);
                                                                        if(_loc5_)
                                                                        {
                                                                        }
                                                                        addr355:
                                                                        §§push(§§pop().outputType);
                                                                     }
                                                                  }
                                                                  §§goto(addr314);
                                                                  §§push(§§pop().libName);
                                                               }
                                                               §§goto(addr313);
                                                               §§push(this._data);
                                                            }
                                                            §§push(this.icon);
                                                            if(!_loc4_)
                                                            {
                                                               §§goto(addr311);
                                                            }
                                                            addr404:
                                                            §§pop().filters = [];
                                                         }
                                                         addr406:
                                                         this._dataDirty = false;
                                                         break;
                                                      }
                                                      addr213:
                                                      §§pop().visible = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr311);
                                                      }
                                                      §§goto(addr406);
                                                   }
                                                   else
                                                   {
                                                      addr185:
                                                      §§push(_loc3_);
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr213);
                                                   }
                                                   §§goto(addr406);
                                                }
                                                addr212:
                                                §§goto(addr213);
                                             }
                                             addr210:
                                             §§pop().includeInLayout = §§pop();
                                             §§goto(addr212);
                                             §§push(_loc3_);
                                          }
                                          _loc3_ = §§pop();
                                          §§goto(addr210);
                                       }
                                       else
                                       {
                                          addr207:
                                          §§push(false);
                                       }
                                       addr208:
                                       §§goto(addr209);
                                       §§push(§§pop());
                                    }
                                    §§goto(addr311);
                                 }
                                 addr353:
                                 §§goto(addr355);
                                 §§push(this._data);
                              }
                              §§pop().dynaBmpSourceName = §§pop();
                              if(!_loc4_)
                              {
                                 §§push(this.background);
                                 if(!_loc4_)
                                 {
                                    addr154:
                                    §§push(this.background);
                                    if(_loc5_)
                                    {
                                       §§push(true);
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(§§pop());
                                          if(!_loc4_)
                                          {
                                             _loc3_ = §§pop();
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                §§pop().includeInLayout = §§pop();
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   §§goto(addr185);
                                                }
                                                §§goto(addr212);
                                             }
                                          }
                                          §§goto(addr210);
                                       }
                                       §§goto(addr209);
                                    }
                                    §§goto(addr208);
                                 }
                                 else
                                 {
                                    addr205:
                                    §§push(this.background);
                                 }
                                 §§goto(addr207);
                              }
                              §§goto(addr201);
                           }
                           addr146:
                           §§goto(addr147);
                           §§push("item_background_good");
                        case 1:
                           §§push(this.background);
                           if(!_loc4_)
                           {
                              §§goto(addr146);
                           }
                           §§goto(addr154);
                        default:
                           §§goto(addr205);
                           §§push(this.background);
                     }
                     return;
                     §§push(_loc3_);
                  }
                  §§push(1);
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr269);
               }
               addr359:
               if(§§pop() == ServerOutputConstants.ASSIST)
               {
                  if(!_loc4_)
                  {
                     addr362:
                     _loc1_ = new GlowFilter(16777215,1,8,8,8,1,false,false);
                     _loc2_ = new DropShadowFilter(0,1,0,1,3,3);
                     if(!_loc4_)
                     {
                        this.icon.filters = [_loc1_,_loc2_];
                        if(_loc5_)
                        {
                        }
                     }
                     §§goto(addr269);
                  }
               }
               else
               {
                  §§goto(addr404);
                  §§push(this.icon);
               }
               §§goto(addr406);
            }
            addr64:
            §§push(§§pop().outputType);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(ServerOutputConstants.PERMISSION);
               if(_loc5_)
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc4_ && _loc3_))
                  {
                     if(!§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr359);
                  }
                  §§pop();
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     §§goto(addr353);
                  }
                  §§goto(addr362);
               }
            }
            §§goto(addr359);
            addr64:
         }
         §§push(this._dataDirty);
         if(!_loc4_)
         {
            §§push(§§pop());
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
               }
            }
            §§pop();
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(Boolean(this._data));
            }
            §§goto(addr64);
         }
         if(§§pop())
         {
            §§goto(addr64);
         }
         §§goto(addr269);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            dispatchEvent(new CityWheelItemEvent(CityWheelItemEvent.ITEM_OVER,true,this.itemIndex));
         }
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            dispatchEvent(new CityWheelItemEvent(CityWheelItemEvent.ITEM_OUT,true));
         }
      }
      
      private function _CityWheelRewardItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 95;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._CityWheelRewardItemRenderer_BriskImageDynaLib1_i(),this._CityWheelRewardItemRenderer_VGroup1_c(),this._CityWheelRewardItemRenderer_BriskImageDynaLib3_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _CityWheelRewardItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.includeInLayout = false;
               if(!_loc3_)
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "background";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr103:
                     BindingManager.executeBindings(this,"background",this.background);
                  }
                  §§goto(addr109);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr109);
               }
            }
         }
         this.background = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr103);
         }
         addr109:
         return _loc1_;
      }
      
      private function _CityWheelRewardItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.height = 95;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr70:
                  _loc1_.document = this;
               }
               §§goto(addr73);
            }
            §§goto(addr60);
         }
         _loc1_.mxmlContent = [this._CityWheelRewardItemRenderer_HGroup1_c()];
         if(!_loc3_)
         {
            addr60:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr70);
               }
            }
            addr73:
            return _loc1_;
         }
         §§goto(addr70);
      }
      
      private function _CityWheelRewardItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityWheelRewardItemRenderer_BriskImageDynaLib2_i()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr69);
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr66:
               _loc1_.document = this;
               §§goto(addr69);
            }
         }
         addr69:
         return _loc1_;
      }
      
      private function _CityWheelRewardItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "icon";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.icon = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            BindingManager.executeBindings(this,"icon",this.icon);
         }
         return _loc1_;
      }
      
      private function _CityWheelRewardItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "separator_main";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 95;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      public function ___CityWheelRewardItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.mouseOverHandler(param1);
         }
      }
      
      public function ___CityWheelRewardItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.mouseOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : BriskImageDynaLib
      {
         return this._1332194002background;
      }
      
      public function set background(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1332194002background;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1332194002background = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._3226745icon = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

