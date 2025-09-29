package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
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
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.SeparatorItemRenderer;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class NeedsItemRenderer extends SeparatorItemRenderer implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _NeedsItemRenderer_BriskImageDynaLib4:BriskImageDynaLib;
      
      private var _398367733checkMark:BriskImageDynaLib;
      
      private var _607253902frameBG:BriskImageDynaLib;
      
      private var _1484033980goodContainer:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _1478417739itemAmount:LocaLabel;
      
      private var _717437366sellAmount:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ResidentialNeedVo;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function NeedsItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc3_))
         {
            §§push(null);
            if(!(_loc4_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               addr55:
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                  }
               }
               this.mx_internal::_watchers = [];
               if(_loc3_ || _loc1_)
               {
                  this.mx_internal::_bindingsByDestination = {};
                  if(!_loc4_)
                  {
                     addr70:
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(!_loc4_)
                     {
                        super();
                        if(_loc3_)
                        {
                           mx_internal::_document = this;
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                                 §§pop().§§slot[1] = this._NeedsItemRenderer_bindingsSetup();
                                 if(_loc3_)
                                 {
                                 }
                                 addr198:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_)
                                 {
                                    addr215:
                                    this.autoDrawBackground = false;
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                    addr248:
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
                                                if(_loc4_)
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(!_loc4_)
                                                      {
                                                         §§push(§§newactivation());
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(_loc4_)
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
                              }
                              addr153:
                              §§pop().§§slot[5]["init"](null);
                              if(!_loc4_)
                              {
                                 addr165:
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return NeedsItemRenderer[param1];
                                 },bindings,watchers);
                                 if(_loc3_ || _loc1_)
                                 {
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr198);
                                    }
                                 }
                                 addr237:
                                 this.addEventListener("creationComplete",this.___NeedsItemRenderer_SeparatorItemRenderer1_creationComplete);
                                 if(!_loc4_)
                                 {
                                    addr245:
                                    i = 0;
                                 }
                                 §§goto(addr248);
                              }
                              §§goto(addr215);
                           }
                        }
                        addr225:
                        this.mxmlContent = [this._NeedsItemRenderer_HGroup1_c()];
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr237);
                        }
                        §§goto(addr215);
                     }
                     §§push(§§newactivation());
                     if(_loc3_ || Boolean(this))
                     {
                        addr113:
                        §§pop().§§slot[3] = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr237);
                     }
                     §§goto(addr245);
                  }
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc1_)
                        {
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_fieldInfoLayer_ui_components_NeedsItemRendererWatcherSetupUtil");
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_ || _loc1_)
                              {
                              }
                              §§goto(addr245);
                           }
                           §§goto(addr225);
                        }
                        §§goto(addr153);
                     }
                     §§goto(addr215);
                  }
                  §§goto(addr165);
               }
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               §§goto(addr113);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr55);
               }
            }
            §§goto(addr70);
         }
         §§pop().§§slot[2] = [];
         if(!_loc4_)
         {
            §§goto(addr70);
         }
         §§goto(addr215);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            NeedsItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr44);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr44:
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            invalidateProperties();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._data = param1 as ResidentialNeedVo;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this._data);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§push(this.image);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this._data);
                           if(!_loc1_)
                           {
                              §§pop().dynaBmpSourceName = §§pop().assetImageName;
                              if(!_loc1_)
                              {
                                 addr225:
                                 §§push(this.image);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§push(this._data);
                                 }
                                 §§pop().alpha = 0.5;
                                 if(_loc2_ || _loc1_)
                                 {
                                    addr238:
                                    this.itemAmount.setStyle("color",7303023);
                                    addr234:
                                 }
                              }
                           }
                           §§pop().dynaLibName = §§pop().assetLibName;
                           if(_loc1_)
                           {
                           }
                           this.sellAmount.text = Math.abs(this._data.requiredAmount) + "x";
                           addr101:
                           if(_loc2_)
                           {
                           }
                           addr152:
                           §§push(this.frameBG);
                           if(!(_loc1_ && _loc2_))
                           {
                              addr220:
                              §§push("needframe_bg_green");
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!_loc1_)
                                 {
                                    addr172:
                                    §§push(this.image);
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr225);
                                 }
                                 addr217:
                                 §§push(this.frameBG);
                              }
                              §§pop().dynaBmpSourceName = §§pop();
                              if(!_loc1_)
                              {
                                 addr223:
                                 §§goto(addr225);
                                 §§push(this.image);
                              }
                              §§goto(addr234);
                           }
                           §§goto(addr220);
                           §§push("needframe_bg_grey");
                        }
                        §§pop().alpha = 1;
                        if(!_loc1_)
                        {
                           §§push(this.itemAmount);
                           if(_loc2_)
                           {
                              §§push("color");
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 addr192:
                                 §§push(7303023);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§pop().setStyle(§§pop(),§§pop());
                                    if(_loc1_)
                                    {
                                       §§goto(addr223);
                                    }
                                    else
                                    {
                                       addr203:
                                    }
                                 }
                              }
                           }
                           §§goto(addr238);
                        }
                        else
                        {
                           §§goto(addr217);
                        }
                     }
                     §§push(this.itemAmount);
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this._data.stockAmount + " / ");
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this._data.maxAmount);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc2_)
                              {
                                 §§pop().text = §§pop();
                                 if(!_loc1_)
                                 {
                                    §§goto(addr101);
                                 }
                                 §§goto(addr203);
                              }
                           }
                           §§goto(addr238);
                        }
                        §§goto(addr192);
                     }
                     §§goto(addr238);
                  }
                  return;
               }
               addr122:
               if(§§pop().stockAmount > 0)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.checkMark);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push("checkmark_green_small");
                        if(!_loc1_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              §§goto(addr152);
                           }
                           §§goto(addr172);
                        }
                     }
                     addr207:
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!_loc1_)
                     {
                        §§goto(addr217);
                     }
                  }
                  §§goto(addr238);
               }
               else
               {
                  §§push(this.checkMark);
               }
               §§goto(addr207);
               §§push("checkmark_grey_small");
            }
         }
         §§goto(addr122);
         §§push(this._data);
      }
      
      private function _NeedsItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.maxHeight = 83;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._NeedsItemRenderer_VGroup1_c(),this._NeedsItemRenderer_BriskImageDynaLib4_i()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NeedsItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.maxHeight = 83;
                  if(_loc2_)
                  {
                     _loc1_.gap = 5;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._NeedsItemRenderer_LocaLabel1_i(),this._NeedsItemRenderer_Group1_i(),this._NeedsItemRenderer_LocaLabel2_i()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr92);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr92);
         }
         _loc1_.document = this;
         addr92:
         return _loc1_;
      }
      
      private function _NeedsItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "sellAmountLabel";
            if(!_loc3_)
            {
               _loc1_.id = "sellAmount";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  this.sellAmount = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"sellAmount",this.sellAmount);
            }
         }
         return _loc1_;
      }
      
      private function _NeedsItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.width = 60;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 52;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._NeedsItemRenderer_BriskImageDynaLib1_i(),this._NeedsItemRenderer_BriskImageDynaLib2_i(),this._NeedsItemRenderer_BriskImageDynaLib3_i()];
               if(_loc3_)
               {
                  _loc1_.id = "goodContainer";
                  if(!_loc2_)
                  {
                     addr68:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr101);
                     }
                     this.goodContainer = _loc1_;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        addr95:
                        BindingManager.executeBindings(this,"goodContainer",this.goodContainer);
                     }
                     §§goto(addr101);
                  }
                  §§goto(addr95);
               }
            }
            addr101:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _NeedsItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_grey";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"frameBG",this.frameBG);
                  §§goto(addr95);
               }
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr95:
               return _loc1_;
            }
            addr74:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            this.frameBG = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.id = "frameBG";
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr74);
         }
         §§goto(addr89);
      }
      
      private function _NeedsItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr57);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.maxWidth = 60;
         if(!_loc2_)
         {
            _loc1_.maxHeight = 52;
            if(_loc3_)
            {
               addr57:
               _loc1_.smoothing = true;
               if(_loc3_)
               {
                  addr62:
                  _loc1_.maintainAspectRation = true;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "image";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        addr99:
                        this.image = _loc1_;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr115);
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr99);
                  }
               }
               BindingManager.executeBindings(this,"image",this.image);
               §§goto(addr115);
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _NeedsItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_grey_small";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr88);
            }
            addr83:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         _loc1_.top = 0;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.right = 0;
            if(!_loc3_)
            {
               _loc1_.id = "checkMark";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr83);
            }
            §§goto(addr88);
         }
         addr88:
         this.checkMark = _loc1_;
         if(!_loc3_)
         {
            addr93:
            BindingManager.executeBindings(this,"checkMark",this.checkMark);
         }
         return _loc1_;
      }
      
      private function _NeedsItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "itemAmount";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         this.itemAmount = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr84:
            BindingManager.executeBindings(this,"itemAmount",this.itemAmount);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _NeedsItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "good_divider";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 5;
                  if(_loc2_)
                  {
                     _loc1_.height = 83;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.id = "_NeedsItemRenderer_BriskImageDynaLib4";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr93:
            this._NeedsItemRenderer_BriskImageDynaLib4 = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         addr98:
         BindingManager.executeBindings(this,"_NeedsItemRenderer_BriskImageDynaLib4",this._NeedsItemRenderer_BriskImageDynaLib4);
         return _loc1_;
      }
      
      public function ___NeedsItemRenderer_SeparatorItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _NeedsItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr68);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc1_))
         {
            §§push(0);
            if(!(_loc2_ && _loc1_))
            {
               §§pop()[§§pop()] = new Binding(this,function():Boolean
               {
                  return this.showSeparator;
               },null,"_NeedsItemRenderer_BriskImageDynaLib4.visible");
               if(!_loc2_)
               {
                  addr68:
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc3_ || _loc3_)
                     {
                        addr80:
                        §§pop()[1] = new Binding(this,function():Boolean
                        {
                           return this.showSeparator;
                        },null,"_NeedsItemRenderer_BriskImageDynaLib4.includeInLayout");
                        addr87:
                        §§push(§§newactivation());
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr87);
            }
            §§goto(addr80);
         }
         addr89:
         return §§pop().§§slot[1];
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMark() : BriskImageDynaLib
      {
         return this._398367733checkMark;
      }
      
      public function set checkMark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._398367733checkMark;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._398367733checkMark = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMark",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get frameBG() : BriskImageDynaLib
      {
         return this._607253902frameBG;
      }
      
      public function set frameBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._607253902frameBG;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameBG",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._607253902frameBG = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodContainer() : Group
      {
         return this._1484033980goodContainer;
      }
      
      public function set goodContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1484033980goodContainer;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1484033980goodContainer = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodContainer",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100313435image;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._100313435image = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmount() : LocaLabel
      {
         return this._1478417739itemAmount;
      }
      
      public function set itemAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1478417739itemAmount;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1478417739itemAmount = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmount",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get sellAmount() : LocaLabel
      {
         return this._717437366sellAmount;
      }
      
      public function set sellAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._717437366sellAmount;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._717437366sellAmount = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sellAmount",_loc2_,param1));
            }
         }
      }
   }
}

