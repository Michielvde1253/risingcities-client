package net.bigpoint.cityrama.view.common.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ConfirmationInfoLayer extends Group implements IBindingClient
   {
      public static const EVENT_CONFIRM_CLICKED:String = "EVENT_CONFIRM_CLICKED";
      
      private static const briskOuterMiddle:BriskDynaVo;
      
      private static const briskMiddle:BriskDynaVo;
      
      private static var _abortButton:MultistateButton;
      
      private static var _confirmButton:MultistateButton;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         EVENT_CONFIRM_CLICKED = "EVENT_CONFIRM_CLICKED";
         if(_loc2_)
         {
         }
         §§goto(addr49);
      }
      
      public static const EVENT_ABORT_CLICKED:String = "EVENT_ABORT_CLICKED";
      
      if(_loc2_)
      {
         briskOuterMiddle = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_outermiddle","gui_popups_paperPopup");
         if(_loc2_)
         {
         }
         §§goto(addr58);
      }
      addr49:
      
      private static const briskCorner:BriskDynaVo = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_corner","gui_popups_paperPopup");
      
      if(!_loc1_)
      {
         addr58:
         briskMiddle = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_middle","gui_popups_paperPopup");
      }
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib1:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib2:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib3:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib5:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib6:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib7:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib8:BriskImageDynaLib;
      
      public var _ConfirmationInfoLayer_BriskImageDynaLib9:BriskImageDynaLib;
      
      private var _1616565516abortBtn:MultistateButton;
      
      private var _1290911217backgroundGroup:VGroup;
      
      private var _1781625235buttonGroup:HGroup;
      
      private var _842377084confirmBtn:MultistateButton;
      
      private var _1787280239costAmountLabel:LocaLabel;
      
      private var _288049369costLabel:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _642714088verificationText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _verificationAmount:Number = -1;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ConfirmationInfoLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || Boolean(this))
               {
                  addr96:
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._ConfirmationInfoLayer_bindingsSetup();
                  if(_loc3_)
                  {
                     addr102:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        addr105:
                        §§pop().§§slot[2] = [];
                        if(_loc3_ || _loc3_)
                        {
                           addr115:
                           §§push(§§newactivation());
                           if(_loc3_ || _loc1_)
                           {
                           }
                           §§pop().§§slot[5]["init"](null);
                           addr156:
                           if(_loc3_ || _loc1_)
                           {
                              addr180:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return ConfirmationInfoLayer[param1];
                              },bindings,watchers);
                              if(!_loc4_)
                              {
                                 addr191:
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                              }
                              addr235:
                              this.minHeight = 160;
                              if(_loc3_)
                              {
                                 addr240:
                                 this.minWidth = 220;
                                 if(_loc3_)
                                 {
                                 }
                                 addr277:
                                 loop0:
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    loop1:
                                    while(true)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       loop2:
                                       while(true)
                                       {
                                          §§push(§§newactivation());
                                          while(§§pop() < §§pop().§§slot[1].length)
                                          {
                                             Binding(bindings[i]).execute();
                                             if(_loc4_ && _loc1_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(!(_loc4_ && _loc1_))
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                if(!(_loc4_ && _loc1_))
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(!(_loc4_ && _loc1_))
                                                   {
                                                      §§push(§§newactivation());
                                                      if(!(_loc4_ && _loc1_))
                                                      {
                                                         §§pop().§§slot[4] = §§pop();
                                                         if(!(_loc3_ || Boolean(this)))
                                                         {
                                                            break;
                                                         }
                                                         continue loop0;
                                                      }
                                                      continue;
                                                   }
                                                }
                                                continue loop2;
                                             }
                                             continue loop1;
                                          }
                                          return;
                                       }
                                    }
                                 }
                              }
                              this.addEventListener("creationComplete",this.___ConfirmationInfoLayer_Group1_creationComplete);
                              if(_loc3_ || _loc1_)
                              {
                              }
                              §§goto(addr277);
                           }
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_ || _loc3_)
                           {
                           }
                           §§goto(addr235);
                        }
                        this.mxmlContent = [this._ConfirmationInfoLayer_VGroup1_i(),this._ConfirmationInfoLayer_VGroup4_c(),this._ConfirmationInfoLayer_BriskImageDynaLib12_c()];
                        if(_loc3_ || _loc2_)
                        {
                           §§goto(addr235);
                        }
                     }
                     addr274:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr277);
                  }
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§goto(addr156);
                  }
                  §§goto(addr274);
               }
               addr273:
               §§goto(addr274);
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc2_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc2_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && _loc1_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           super();
                           if(_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§goto(addr96);
                                 }
                                 §§goto(addr105);
                              }
                              §§goto(addr191);
                           }
                           §§goto(addr235);
                        }
                     }
                     §§goto(addr102);
                  }
                  §§goto(addr115);
               }
               §§goto(addr240);
            }
            §§goto(addr105);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc4_ && _loc3_))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr273);
            }
            §§goto(addr180);
         }
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_ConfirmationInfoLayerWatcherSetupUtil");
            if(!_loc4_)
            {
               §§goto(addr96);
            }
            §§goto(addr240);
         }
         §§goto(addr115);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || ConfirmationInfoLayer)
         {
            ConfirmationInfoLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this._isDirty);
               if(_loc2_ || _loc1_)
               {
                  §§push(§§pop());
                  if(!(_loc1_ && _loc1_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  addr77:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr85:
                        this._isDirty = false;
                        if(_loc2_)
                        {
                        }
                     }
                     this.costAmountLabel.text = LocaUtils.getThousendSeperatedNumber(this._verificationAmount);
                  }
               }
               §§pop();
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr77);
                  §§push(this._verificationAmount > 0);
               }
               §§goto(addr85);
            }
         }
      }
      
      public function set verificationAmount(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(RandomUtilities.isUnEqual(param1,this._verificationAmount))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._verificationAmount = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr63:
               invalidateProperties();
            }
            §§goto(addr65);
         }
         this._isDirty = true;
         if(_loc3_)
         {
            §§goto(addr63);
         }
         addr65:
      }
      
      private function handleAbort(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(EVENT_ABORT_CLICKED,true,true));
         }
      }
      
      private function handleConfirm(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            dispatchEvent(new Event(EVENT_CONFIRM_CLICKED,true,true));
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.header.text = LocaUtils.getString("rcl.guiinfolayer.confirmation","rcl.guiinfolayer.confirmation.header.capital");
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         this.verificationText.text = LocaUtils.getString("rcl.guiinfolayer.confirmation","rcl.guiinfolayer.confirmation.text");
         if(!_loc3_)
         {
            this.costLabel.text = LocaUtils.getString("rcl.guiinfolayer.confirmation","rcl.guiinfolayer.confirmation.costs");
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr68);
         }
         invalidateSize();
         addr68:
      }
      
      private function _ConfirmationInfoLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
               }
               addr104:
               BindingManager.executeBindings(this,"backgroundGroup",this.backgroundGroup);
               §§goto(addr110);
            }
            addr67:
            _loc1_.id = "backgroundGroup";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr89);
                  }
               }
            }
            this.backgroundGroup = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ConfirmationInfoLayer_HGroup1_c(),this._ConfirmationInfoLayer_HGroup2_c(),this._ConfirmationInfoLayer_HGroup3_c()];
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr67);
         }
         addr89:
         _loc1_.document = this;
         if(_loc3_ && _loc3_)
         {
         }
         addr110:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               _loc1_.mxmlContent = [this._ConfirmationInfoLayer_BriskImageDynaLib1_i(),this._ConfirmationInfoLayer_BriskImageDynaLib2_i(),this._ConfirmationInfoLayer_BriskImageDynaLib3_i()];
               §§goto(addr57);
            }
            §§goto(addr47);
         }
         _loc1_.height = 12;
         if(_loc3_)
         {
            addr47:
            _loc1_.verticalAlign = "bottom";
            if(_loc3_ || Boolean(this))
            {
               addr57:
               if(_loc3_ || _loc3_)
               {
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
               _loc1_.document = this;
               §§goto(addr88);
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.rotation = -90;
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.width = 12;
         if(!_loc3_)
         {
            _loc1_.height = 12;
            if(_loc2_ || _loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib1";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr88:
                  this._ConfirmationInfoLayer_BriskImageDynaLib1 = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr98);
                  }
               }
               §§goto(addr98);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         addr98:
         BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib1",this._ConfirmationInfoLayer_BriskImageDynaLib1);
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 12;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.bottom = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr72:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr105);
            }
            addr89:
            this._ConfirmationInfoLayer_BriskImageDynaLib2 = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib2",this._ConfirmationInfoLayer_BriskImageDynaLib2);
            }
            §§goto(addr105);
         }
         _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib2";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr105:
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr72);
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.rotation = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 12;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr74);
            }
            addr52:
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib3";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr74);
                     }
                  }
                  §§goto(addr79);
               }
               §§goto(addr74);
            }
            §§goto(addr89);
         }
         _loc1_.height = 12;
         if(_loc3_)
         {
            §§goto(addr52);
         }
         addr74:
         _loc1_.document = this;
         if(_loc3_)
         {
            addr79:
            this._ConfirmationInfoLayer_BriskImageDynaLib3 = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr89:
               BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib3",this._ConfirmationInfoLayer_BriskImageDynaLib3);
            }
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr54:
               _loc1_.mxmlContent = [this._ConfirmationInfoLayer_VGroup2_c(),this._ConfirmationInfoLayer_BriskImageDynaLib5_i(),this._ConfirmationInfoLayer_VGroup3_c()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr73);
            }
            §§goto(addr70);
         }
         _loc1_.gap = 0;
         if(_loc3_)
         {
            §§goto(addr54);
         }
         addr70:
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.width = 12;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr64);
         }
         _loc1_.horizontalAlign = "right";
         if(!_loc2_)
         {
            addr64:
            _loc1_.mxmlContent = [this._ConfirmationInfoLayer_BriskImageDynaLib4_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.rotation = -90;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 12;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib4";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr78);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr78);
         }
         addr78:
         this._ConfirmationInfoLayer_BriskImageDynaLib4 = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib4",this._ConfirmationInfoLayer_BriskImageDynaLib4);
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib5";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr84:
                  this._ConfirmationInfoLayer_BriskImageDynaLib5 = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib5",this._ConfirmationInfoLayer_BriskImageDynaLib5);
                  }
               }
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr95:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _ConfirmationInfoLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.width = 12;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc3_))
            {
               addr61:
               _loc1_.horizontalAlign = "left";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ConfirmationInfoLayer_BriskImageDynaLib6_i()];
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr100);
                  }
               }
            }
            §§goto(addr100);
         }
         addr100:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.rotation = 90;
            if(_loc2_)
            {
               _loc1_.width = 12;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr104);
               }
               _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib6";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr88:
                  this._ConfirmationInfoLayer_BriskImageDynaLib6 = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib6",this._ConfirmationInfoLayer_BriskImageDynaLib6);
                  }
               }
               §§goto(addr104);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         addr104:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 12;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._ConfirmationInfoLayer_BriskImageDynaLib7_i(),this._ConfirmationInfoLayer_BriskImageDynaLib8_i(),this._ConfirmationInfoLayer_BriskImageDynaLib9_i()];
         if(_loc2_)
         {
            addr74:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr79);
               }
            }
            §§goto(addr79);
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.rotation = 180;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr51);
         }
         _loc1_.width = 12;
         if(_loc2_ || _loc3_)
         {
            addr51:
            _loc1_.height = 12;
            if(!_loc3_)
            {
               _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib7";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr104);
                     }
                  }
               }
            }
            this._ConfirmationInfoLayer_BriskImageDynaLib7 = _loc1_;
            if(_loc2_ || _loc2_)
            {
               BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib7",this._ConfirmationInfoLayer_BriskImageDynaLib7);
            }
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.rotation = 180;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.height = 12;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib8";
               if(_loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
         }
         this._ConfirmationInfoLayer_BriskImageDynaLib8 = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr79);
         }
         addr79:
         BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib8",this._ConfirmationInfoLayer_BriskImageDynaLib8);
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.rotation = 90;
            if(_loc2_)
            {
               _loc1_.width = 12;
               if(!_loc3_)
               {
                  _loc1_.height = 12;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            _loc1_.id = "_ConfirmationInfoLayer_BriskImageDynaLib9";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr68:
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr78);
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
            §§goto(addr78);
         }
         addr78:
         this._ConfirmationInfoLayer_BriskImageDynaLib9 = _loc1_;
         if(_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"_ConfirmationInfoLayer_BriskImageDynaLib9",this._ConfirmationInfoLayer_BriskImageDynaLib9);
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.paddingTop = 10;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr86:
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ConfirmationInfoLayer_Group2_c(),this._ConfirmationInfoLayer_Group3_c(),this._ConfirmationInfoLayer_VGroup5_c(),this._ConfirmationInfoLayer_BriskImageDynaLib10_c(),this._ConfirmationInfoLayer_HGroup5_c(),this._ConfirmationInfoLayer_HGroup6_i()];
                     addr91:
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr133);
                     }
                  }
               }
            }
            _loc1_.paddingLeft = 8;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingRight = 8;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.paddingBottom = 13;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr86);
                  }
               }
               §§goto(addr133);
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr133:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 30;
               if(_loc3_ && Boolean(this))
               {
               }
               addr72:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr82);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ConfirmationInfoLayer_BlueBarComponent1_c(),this._ConfirmationInfoLayer_HGroup4_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr72);
            }
         }
         addr82:
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr69);
               }
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                        _loc1_.paddingLeft = 40;
                        if(_loc3_)
                        {
                        }
                        addr76:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr86);
         }
         _loc1_.paddingRight = 40;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ConfirmationInfoLayer_LocaLabel1_i()];
            if(_loc3_ || _loc2_)
            {
            }
            addr86:
            _loc1_.document = this;
            addr89:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _ConfirmationInfoLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "progressBarLabel";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr52);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr52:
            _loc1_.maxDisplayedLines = 2;
            if(!_loc2_)
            {
               _loc1_.id = "header";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            this.header = _loc1_;
            if(_loc3_)
            {
               addr94:
               BindingManager.executeBindings(this,"header",this.header);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _ConfirmationInfoLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr49);
            }
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ConfirmationInfoLayer_LocaLabel2_i()];
                  if(_loc3_)
                  {
                  }
                  addr66:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr66);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "infoLabel";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 90;
               if(_loc3_)
               {
                  _loc1_.id = "verificationText";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               addr79:
               BindingManager.executeBindings(this,"verificationText",this.verificationText);
            }
            this.verificationText = _loc1_;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            §§goto(addr63);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         addr63:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr68:
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 90;
                  if(!_loc3_)
                  {
                     _loc1_.gap = 6;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr69);
               }
               _loc1_.mxmlContent = [this._ConfirmationInfoLayer_LocaLabel3_i(),this._ConfirmationInfoLayer_LocaLabel4_i(),this._ConfirmationInfoLayer_BriskImageDynaLib11_c()];
               if(!_loc3_)
               {
                  §§goto(addr69);
               }
            }
         }
         _loc1_.document = this;
         addr69:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc2_)
         {
            _loc1_.styleName = "residentialOutputItem";
            if(!_loc3_)
            {
               _loc1_.id = "costLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr78);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr78);
            }
            §§goto(addr83);
         }
         addr78:
         this.costLabel = _loc1_;
         if(_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"costLabel",this.costLabel);
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "postitHeader";
            if(_loc3_)
            {
               _loc1_.setStyle("fontSize",11);
               if(!_loc2_)
               {
                  _loc1_.id = "costAmountLabel";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr91);
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            addr75:
            this.costAmountLabel = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"costAmountLabel",this.costAmountLabel);
            }
            §§goto(addr91);
         }
         addr91:
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "dd_button_icon";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ConfirmationInfoLayer_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.gap = 20;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr107);
               }
               _loc1_.minWidth = 200;
               if(_loc2_)
               {
               }
               addr61:
               _loc1_.mxmlContent = [this._ConfirmationInfoLayer_MultistateButton1_i(),this._ConfirmationInfoLayer_MultistateButton2_i()];
               if(_loc2_)
               {
                  addr70:
                  _loc1_.id = "buttonGroup";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr92);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr92:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr102:
                     this.buttonGroup = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
               addr107:
               BindingManager.executeBindings(this,"buttonGroup",this.buttonGroup);
               return _loc1_;
            }
            §§goto(addr102);
         }
         _loc1_.minHeight = 40;
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr70);
      }
      
      private function _ConfirmationInfoLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "abort";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr144);
            }
            §§goto(addr123);
         }
         _loc1_.minWidth = 90;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.minHeight = 40;
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.imageNameLeft = "icon_cancel";
         if(_loc3_ || Boolean(this))
         {
            addr72:
            _loc1_.libNameLeft = "gui_popups_miniLayer";
            if(_loc3_)
            {
               _loc1_.addEventListener("creationComplete",this.__abortBtn_creationComplete);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr89:
                  _loc1_.addEventListener("click",this.__abortBtn_click);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "abortBtn";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  addr123:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr128:
                     this.abortBtn = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr144);
                  }
                  BindingManager.executeBindings(this,"abortBtn",this.abortBtn);
                  §§goto(addr144);
               }
               §§goto(addr128);
            }
            addr144:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      public function __abortBtn_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.abortBtn.invalidateSize();
         }
      }
      
      public function __abortBtn_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleAbort(param1);
         }
      }
      
      private function _ConfirmationInfoLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "confirm";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.minWidth = 90;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.minHeight = 40;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr116);
                  }
                  addr94:
                  _loc1_.addEventListener("click",this.__confirmBtn_click);
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr133);
               }
            }
            _loc1_.showSparkle = true;
            if(_loc3_ || _loc3_)
            {
               _loc1_.imageNameLeft = "icon_check";
               if(_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.addEventListener("creationComplete",this.__confirmBtn_creationComplete);
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr116);
            }
            §§goto(addr94);
         }
         _loc1_.id = "confirmBtn";
         if(!(_loc2_ && _loc2_))
         {
            addr116:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr133:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr148:
                  BindingManager.executeBindings(this,"confirmBtn",this.confirmBtn);
               }
               §§goto(addr154);
            }
            this.confirmBtn = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr148);
            }
            addr154:
            return _loc1_;
         }
         §§goto(addr133);
      }
      
      public function __confirmBtn_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.confirmBtn.invalidateSize();
         }
      }
      
      public function __confirmBtn_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.handleConfirm(param1);
         }
      }
      
      private function _ConfirmationInfoLayer_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = -4;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr64:
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
            _loc1_.document = this;
            §§goto(addr77);
         }
         _loc1_.left = -10;
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "infolayer_icon_rc";
            if(_loc2_ && _loc2_)
            {
            }
            addr77:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      public function ___ConfirmationInfoLayer_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _ConfirmationInfoLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc2_)
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(0);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                        {
                           return briskCorner;
                        },null,"_ConfirmationInfoLayer_BriskImageDynaLib1.briskDynaVo");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc2_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                    {
                                       return briskOuterMiddle;
                                    },null,"_ConfirmationInfoLayer_BriskImageDynaLib2.briskDynaVo");
                                    if(_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr295);
                                    }
                                    addr209:
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       addr217:
                                       §§push(§§pop().§§slot[1]);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(7);
                                          if(_loc3_ || _loc3_)
                                          {
                                             addr233:
                                             §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                             {
                                                return briskOuterMiddle;
                                             },null,"_ConfirmationInfoLayer_BriskImageDynaLib8.briskDynaVo");
                                             if(_loc2_ && _loc1_)
                                             {
                                             }
                                             §§push(§§newactivation());
                                             if(_loc2_ && _loc3_)
                                             {
                                             }
                                             §§goto(addr307);
                                          }
                                          §§goto(addr299);
                                       }
                                       §§goto(addr298);
                                    }
                                    §§goto(addr295);
                                 }
                              }
                              addr169:
                              §§push(5);
                              if(_loc2_ && _loc1_)
                              {
                              }
                              §§goto(addr233);
                           }
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(2);
                              if(_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                 {
                                    return briskCorner;
                                 },null,"_ConfirmationInfoLayer_BriskImageDynaLib3.briskDynaVo");
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(§§newactivation());
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    addr194:
                                    §§push(§§pop().§§slot[1]);
                                    if(_loc2_)
                                    {
                                    }
                                    §§push(8);
                                    if(!_loc2_)
                                    {
                                       §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                       {
                                          return briskCorner;
                                       },null,"_ConfirmationInfoLayer_BriskImageDynaLib9.briskDynaVo");
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§goto(addr233);
                                       }
                                    }
                                    §§goto(addr299);
                                 }
                                 addr191:
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§goto(addr194);
                                 }
                                 §§push(§§pop().§§slot[1]);
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§goto(addr194);
                                 }
                                 §§goto(addr295);
                              }
                              addr119:
                              §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                              {
                                 return briskOuterMiddle;
                              },null,"_ConfirmationInfoLayer_BriskImageDynaLib4.briskDynaVo");
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§push(§§pop().§§slot[1]);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr217);
                              }
                              §§goto(addr233);
                           }
                           §§push(4);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                              {
                                 return briskMiddle;
                              },null,"_ConfirmationInfoLayer_BriskImageDynaLib5.briskDynaVo");
                              if(!_loc2_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr295);
                              }
                              §§goto(addr233);
                           }
                        }
                     }
                     addr177:
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return briskOuterMiddle;
                     },null,"_ConfirmationInfoLayer_BriskImageDynaLib6.briskDynaVo");
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr191);
                     }
                     §§goto(addr299);
                  }
                  §§push(6);
                  if(_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return briskCorner;
                     },null,"_ConfirmationInfoLayer_BriskImageDynaLib7.briskDynaVo");
                     if(!_loc2_)
                     {
                        §§goto(addr209);
                     }
                  }
                  §§goto(addr233);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_)
               {
                  §§goto(addr169);
               }
               §§goto(addr299);
            }
            §§push(§§newactivation());
            if(_loc3_ || _loc1_)
            {
               §§goto(addr191);
            }
            addr295:
            §§push(§§pop().§§slot[1]);
            if(_loc3_)
            {
               addr299:
               §§pop()[9] = new Binding(this,function():Number
               {
                  return header.width + 10;
               },null,"verificationText.maxWidth");
               addr307:
               §§push(result);
               addr298:
            }
            return §§pop();
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§push(3);
            if(!_loc2_)
            {
               §§goto(addr119);
            }
            §§goto(addr177);
         }
         §§goto(addr169);
      }
      
      [Bindable(event="propertyChange")]
      public function get abortBtn() : MultistateButton
      {
         return this._1616565516abortBtn;
      }
      
      public function set abortBtn(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1616565516abortBtn;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1616565516abortBtn = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"abortBtn",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundGroup() : VGroup
      {
         return this._1290911217backgroundGroup;
      }
      
      public function set backgroundGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1290911217backgroundGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._1290911217backgroundGroup = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr58);
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonGroup() : HGroup
      {
         return this._1781625235buttonGroup;
      }
      
      public function set buttonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1781625235buttonGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1781625235buttonGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get confirmBtn() : MultistateButton
      {
         return this._842377084confirmBtn;
      }
      
      public function set confirmBtn(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._842377084confirmBtn;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._842377084confirmBtn = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"confirmBtn",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get costAmountLabel() : LocaLabel
      {
         return this._1787280239costAmountLabel;
      }
      
      public function set costAmountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1787280239costAmountLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costAmountLabel",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1787280239costAmountLabel = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get costLabel() : LocaLabel
      {
         return this._288049369costLabel;
      }
      
      public function set costLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._288049369costLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._288049369costLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1221270899header = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get verificationText() : LocaLabel
      {
         return this._642714088verificationText;
      }
      
      public function set verificationText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._642714088verificationText;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"verificationText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._642714088verificationText = param1;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr54);
         }
         addr68:
      }
   }
}

