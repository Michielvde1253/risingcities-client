package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.GoodUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class GoodUiInfolayerContent extends AbstractUIInfolayerComponent implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      public var _GoodUiInfolayerContent_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _308835287consumerGroup:VGroup;
      
      private var _840871357consumerText:LocaLabel;
      
      private var _450047601consumerTextLabel:LocaLabel;
      
      private var _1461658125producerGroup:VGroup;
      
      private var _601714655producerText:LocaLabel;
      
      private var _1458228651producerTextLabel:LocaLabel;
      
      private var _1286778554specialGroup:VGroup;
      
      private var _1615133998specialtextLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:GoodUiInfolayerContentVo;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function GoodUiInfolayerContent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§push(null);
            if(!(_loc3_ && _loc1_))
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  addr194:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc3_ && _loc1_))
                  {
                     addr211:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return GoodUiInfolayerContent[param1];
                     },bindings,watchers);
                     if(!_loc3_)
                     {
                        addr222:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ || Boolean(this))
                        {
                           addr244:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                           }
                        }
                        addr271:
                        this.mxmlContentFactory = new DeferredInstanceFromFunction(this._GoodUiInfolayerContent_Array1_c);
                        if(_loc4_ || _loc3_)
                        {
                           addr284:
                           §§push(§§newactivation());
                        }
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
                                    if(!(_loc4_ || _loc2_))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc4_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          continue loop0;
                                       }
                                       continue;
                                    }
                                    continue loop1;
                                 }
                                 return;
                              }
                           }
                        }
                     }
                  }
                  this.maxWidth = 230;
                  if(!_loc3_)
                  {
                     addr266:
                     this.width = 230;
                     if(_loc4_)
                     {
                     }
                     §§goto(addr271);
                  }
                  §§goto(addr284);
               }
               addr191:
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§goto(addr194);
               }
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc3_ && _loc3_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  §§goto(addr222);
               }
               §§goto(addr266);
            }
            this.mx_internal::_bindingsByDestination = {};
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!(_loc3_ && _loc2_))
               {
                  super();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     mx_internal::_document = this;
                     if(_loc4_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[1] = this._GoodUiInfolayerContent_bindingsSetup();
                           if(_loc4_ || _loc1_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                                 §§pop().§§slot[2] = [];
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc3_)
                                    {
                                    }
                                 }
                                 §§goto(addr284);
                              }
                              §§pop().§§slot[3] = this;
                              if(!_loc3_)
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_GoodUiInfolayerContentWatcherSetupUtil");
                                          if(_loc3_ && _loc2_)
                                          {
                                          }
                                          §§goto(addr244);
                                       }
                                    }
                                    §§goto(addr194);
                                 }
                              }
                              §§goto(addr284);
                           }
                        }
                     }
                  }
                  §§goto(addr222);
               }
               §§goto(addr211);
            }
            §§goto(addr191);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr222);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            GoodUiInfolayerContent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr55);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || _loc3_)
            {
               addr55:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!(param1 is AbstractUIInfolayerContentVo))
            {
               throw new ArgumentError("Wrong Vo for this component use GoodUiInfolayerContentVo " + this);
            }
            if(!_loc2_)
            {
               this._implementationData = param1 as GoodUiInfolayerContentVo;
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         super.data = param1;
         if(_loc3_)
         {
         }
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = 0;
         var _loc3_:* = null;
         var _loc4_:* = null;
         if(_loc8_ || Boolean(this))
         {
            §§push(this._implementationData);
            if(!_loc7_)
            {
               §§push(§§pop());
               if(!(_loc7_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§pop();
                        if(!_loc7_)
                        {
                           §§push(_dirty);
                           if(_loc8_)
                           {
                           }
                        }
                        this.specialGroup.visible = this.specialGroup.includeInLayout = this._implementationData.goodType != ServerTagConstants.GOOD_NORMAL && this._implementationData.goodType != ServerTagConstants.GOOD_CONSTRUCTION;
                        addr247:
                        if(_loc8_)
                        {
                           addr132:
                           this.producerGroup.visible = this.producerGroup.includeInLayout = this._implementationData.productionBuildingLocaleIds.length > 0;
                           if(!(_loc7_ && Boolean(_loc1_)))
                           {
                              addr155:
                              this.consumerGroup.visible = this.consumerGroup.includeInLayout = this._implementationData.consumerBuildingLocaleIds.length > 0;
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 addr180:
                                 §§push(this._implementationData.goodType);
                                 if(_loc8_)
                                 {
                                    if(§§pop() == ServerTagConstants.GOOD_EVENT)
                                    {
                                       if(!_loc7_)
                                       {
                                          addr188:
                                          §§push(this.specialtextLabel);
                                          if(_loc8_)
                                          {
                                             §§push(LocaUtils);
                                             §§push("rcl.citysquarequests.");
                                             if(!_loc7_)
                                             {
                                                §§push(§§pop() + this._implementationData.currentEventLocaleId);
                                             }
                                             §§push("rcl.citysquarequests.");
                                             if(!_loc7_)
                                             {
                                                §§push(this._implementationData);
                                                if(_loc8_ || Boolean(this))
                                                {
                                                   addr235:
                                                   §§push(§§pop().currentEventLocaleId);
                                                   if(!(_loc7_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc8_ || Boolean(_loc3_))
                                                      {
                                                         §§push(§§pop() + ".goods.tooltip.");
                                                         if(_loc8_)
                                                         {
                                                            §§push(this._implementationData);
                                                         }
                                                      }
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                }
                                                §§goto(addr235);
                                                §§push(§§pop().goodLocaleId);
                                             }
                                             §§push(§§pop().getString(§§pop(),§§pop()));
                                             if(_loc8_)
                                             {
                                                §§pop().text = §§pop();
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             else
                                             {
                                                addr276:
                                                §§pop().text = §§pop();
                                                if(_loc7_)
                                                {
                                                }
                                             }
                                             addr355:
                                             §§push(0);
                                             if(!_loc7_)
                                             {
                                                _loc2_ = §§pop();
                                                addr359:
                                                §§push(0);
                                             }
                                             var _loc5_:* = §§pop();
                                             var _loc6_:* = this._implementationData.productionBuildingLocaleIds;
                                             loop0:
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc6_,_loc5_));
                                                if(!(_loc7_ && Boolean(this)))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc8_)
                                                      {
                                                         if(!(_loc7_ && Boolean(this)))
                                                         {
                                                            if(!(_loc7_ && Boolean(this)))
                                                            {
                                                               this.producerText.text = _loc1_;
                                                               if(!(_loc7_ && Boolean(_loc1_)))
                                                               {
                                                                  this.consumerTextLabel.text = LocaUtils.getString("rcl.guiinfolayer.goods","rcl.guiinfolayer.goods.normal.usedin.label");
                                                                  §§goto(addr626);
                                                               }
                                                            }
                                                            this.consumerText.text = _loc1_;
                                                            if(_loc8_ || Boolean(_loc1_))
                                                            {
                                                               §§goto(addr624);
                                                            }
                                                            addr626:
                                                            if(_loc8_)
                                                            {
                                                               _loc1_ = "";
                                                               if(!_loc7_)
                                                               {
                                                                  §§push(0);
                                                                  if(_loc8_ || Boolean(_loc3_))
                                                                  {
                                                                     _loc2_ = §§pop();
                                                                     if(_loc7_)
                                                                     {
                                                                     }
                                                                     addr624:
                                                                     super.commitProperties();
                                                                  }
                                                                  addr494:
                                                                  _loc5_ = §§pop();
                                                                  if(_loc7_ && Boolean(_loc3_))
                                                                  {
                                                                  }
                                                                  if(_loc7_ && Boolean(this))
                                                                  {
                                                                  }
                                                                  §§goto(addr624);
                                                               }
                                                               §§goto(addr494);
                                                               §§push(0);
                                                            }
                                                            return;
                                                         }
                                                         _loc6_ = this._implementationData.consumerBuildingLocaleIds;
                                                         if(_loc8_ || Boolean(_loc1_))
                                                         {
                                                            addr595:
                                                            while(true)
                                                            {
                                                               §§push(§§hasnext(_loc6_,_loc5_));
                                                               break loop0;
                                                            }
                                                            addr595:
                                                         }
                                                         while(true)
                                                         {
                                                            if(_loc2_ < this._implementationData.consumerBuildingLocaleIds.length - 1)
                                                            {
                                                               if(_loc8_ || Boolean(this))
                                                               {
                                                                  addr589:
                                                                  §§push(_loc1_);
                                                                  while(true)
                                                                  {
                                                                     §§push("<br>");
                                                                     addr590:
                                                                     while(true)
                                                                     {
                                                                        _loc1_ = §§pop() + §§pop();
                                                                        if(_loc7_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr589:
                                                               }
                                                               §§goto(addr595);
                                                            }
                                                            addr594:
                                                            while(true)
                                                            {
                                                               _loc2_++;
                                                               §§goto(addr595);
                                                            }
                                                         }
                                                         addr574:
                                                      }
                                                      addr604:
                                                      §§goto(addr494);
                                                   }
                                                   else
                                                   {
                                                      §§push(§§nextvalue(_loc5_,_loc6_));
                                                      if(_loc8_ || Boolean(_loc2_))
                                                      {
                                                         _loc3_ = §§pop();
                                                         if(_loc8_)
                                                         {
                                                            §§push(_loc1_);
                                                            if(_loc7_ && Boolean(_loc3_))
                                                            {
                                                            }
                                                            addr425:
                                                            _loc1_ = §§pop() + "<br>";
                                                            if(!_loc7_)
                                                            {
                                                               addr430:
                                                               _loc2_++;
                                                            }
                                                            continue;
                                                         }
                                                         addr424:
                                                         §§goto(addr425);
                                                         §§push(_loc1_);
                                                      }
                                                      §§push(LocaUtils);
                                                      §§push("rcl.playfielditems.name");
                                                      §§push("rcl.playfielditems.name.");
                                                      if(_loc8_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() + _loc3_);
                                                      }
                                                      §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                                                      if(_loc8_)
                                                      {
                                                         _loc1_ = §§pop();
                                                         if(_loc8_ || Boolean(_loc2_))
                                                         {
                                                            if(_loc2_ < this._implementationData.productionBuildingLocaleIds.length - 1)
                                                            {
                                                               if(_loc8_)
                                                               {
                                                                  §§goto(addr424);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr430);
                                                      }
                                                      §§goto(addr425);
                                                   }
                                                }
                                                break;
                                             }
                                             while(true)
                                             {
                                                if(!§§pop())
                                                {
                                                   §§goto(addr604);
                                                }
                                                else
                                                {
                                                   §§push(§§nextvalue(_loc5_,_loc6_));
                                                   if(_loc8_)
                                                   {
                                                      _loc4_ = §§pop();
                                                      if(_loc8_)
                                                      {
                                                         §§push(LocaUtils);
                                                         §§push("rcl.playfielditems.name");
                                                         §§push("rcl.playfielditems.name.");
                                                         if(_loc8_)
                                                         {
                                                            §§push(§§pop() + _loc4_);
                                                         }
                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                         if(_loc8_ || Boolean(_loc1_))
                                                         {
                                                            §§push("");
                                                            if(!(_loc7_ && Boolean(this)))
                                                            {
                                                               if(§§pop() == §§pop())
                                                               {
                                                                  continue;
                                                               }
                                                               if(_loc8_)
                                                               {
                                                                  §§push(_loc1_);
                                                                  if(_loc8_)
                                                                  {
                                                                  }
                                                                  addr566:
                                                                  _loc1_ = §§pop();
                                                                  if(!(_loc7_ && Boolean(_loc1_)))
                                                                  {
                                                                     §§goto(addr574);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr590);
                                                         }
                                                         §§goto(addr589);
                                                      }
                                                      §§goto(addr594);
                                                   }
                                                   §§push(LocaUtils);
                                                   §§push("rcl.playfielditems.name");
                                                   §§push("rcl.playfielditems.name.");
                                                   if(_loc8_)
                                                   {
                                                      §§push(§§pop() + _loc4_);
                                                   }
                                                   §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                                                   if(!_loc7_)
                                                   {
                                                      §§goto(addr566);
                                                   }
                                                   §§goto(addr589);
                                                }
                                             }
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.specialtextLabel);
                                       if(_loc8_ || Boolean(_loc1_))
                                       {
                                          §§push(LocaUtils);
                                          §§push("rcl.guiinfolayer.goods");
                                          §§push("rcl.guiinfolayer.goods.special.");
                                          if(!_loc7_)
                                          {
                                             §§push(§§pop() + this._implementationData.goodLocaleId);
                                             if(_loc8_ || Boolean(_loc1_))
                                             {
                                                §§push(§§pop() + ".flavor");
                                             }
                                          }
                                          §§goto(addr276);
                                          §§push(§§pop().getString(§§pop(),§§pop()));
                                       }
                                    }
                                    addr316:
                                    §§pop().visible = this.specialtextLabel.includeInLayout = false;
                                    if(!(_loc7_ && Boolean(_loc1_)))
                                    {
                                       addr332:
                                       this.producerTextLabel.text = LocaUtils.getString("rcl.guiinfolayer.goods","rcl.guiinfolayer.goods.normal.producedin.label");
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    §§goto(addr359);
                                 }
                                 if(§§pop() == "")
                                 {
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr355);
                                 }
                                 §§goto(addr332);
                              }
                              _loc1_ = "";
                              if(!(_loc7_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr355);
                              }
                              §§goto(addr359);
                           }
                           §§goto(addr316);
                           §§push(this.specialtextLabel);
                        }
                        §§goto(addr332);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_INFO;
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§push(this._implementationData);
                           if(_loc8_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr180);
                        }
                        §§goto(addr188);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr624);
               }
               addr89:
               if(§§pop())
               {
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_LOCKED;
                     if(_loc7_)
                     {
                     }
                     §§goto(addr132);
                  }
               }
               §§goto(addr247);
            }
            §§goto(addr89);
            §§push(§§pop().locked);
         }
         §§push(LocaUtils);
         §§push("rcl.guiinfolayer.goods");
         §§push("rcl.guiinfolayer.goods.special.");
         if(!(_loc7_ && Boolean(_loc1_)))
         {
            §§push(§§pop() + this._implementationData.goodLocaleId);
            if(_loc8_)
            {
            }
            addr297:
            §§goto(addr180);
            §§push(§§pop().getString(§§pop(),§§pop()));
         }
         §§goto(addr297);
         §§push(§§pop() + ".flavor");
      }
      
      private function _GoodUiInfolayerContent_Array1_c() : Array
      {
         return [this._GoodUiInfolayerContent_VGroup1_c()];
      }
      
      private function _GoodUiInfolayerContent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxWidth = 230;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.paddingLeft = 5;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr97);
                  }
               }
            }
         }
         _loc1_.paddingRight = 5;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._GoodUiInfolayerContent_VGroup2_i(),this._GoodUiInfolayerContent_VGroup3_i(),this._GoodUiInfolayerContent_VGroup4_i()];
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr97:
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr85:
               BindingManager.executeBindings(this,"specialGroup",this.specialGroup);
               §§goto(addr91);
            }
         }
         _loc1_.mxmlContent = [this._GoodUiInfolayerContent_LocaLabel1_i()];
         if(!_loc3_)
         {
            _loc1_.id = "specialGroup";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr91);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
            }
            addr91:
            return _loc1_;
         }
         this.specialGroup = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         §§goto(addr85);
      }
      
      private function _GoodUiInfolayerContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "infoLabel";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 80;
               if(_loc2_)
               {
                  _loc1_.id = "specialtextLabel";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr83:
               BindingManager.executeBindings(this,"specialtextLabel",this.specialtextLabel);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr83);
         }
         this.specialtextLabel = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._GoodUiInfolayerContent_BriskImageDynaLib1_i(),this._GoodUiInfolayerContent_LocaLabel2_i(),this._GoodUiInfolayerContent_LocaLabel3_i()];
            if(_loc2_)
            {
               addr57:
               _loc1_.id = "producerGroup";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr74:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr89);
                     }
                  }
               }
               this.producerGroup = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr89);
               }
               addr89:
               BindingManager.executeBindings(this,"producerGroup",this.producerGroup);
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _GoodUiInfolayerContent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr100);
            }
            addr94:
            BindingManager.executeBindings(this,"_GoodUiInfolayerContent_BriskImageDynaLib1",this._GoodUiInfolayerContent_BriskImageDynaLib1);
            §§goto(addr100);
         }
         _loc1_.id = "_GoodUiInfolayerContent_BriskImageDynaLib1";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr84:
            this._GoodUiInfolayerContent_BriskImageDynaLib1 = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr94);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _GoodUiInfolayerContent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "infoLabelLeft";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 80;
               if(_loc2_ || Boolean(this))
               {
               }
               addr88:
               BindingManager.executeBindings(this,"producerTextLabel",this.producerTextLabel);
               §§goto(addr94);
            }
            _loc1_.id = "producerTextLabel";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr94:
                     return _loc1_;
                  }
                  §§goto(addr88);
               }
            }
         }
         this.producerTextLabel = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr88);
      }
      
      private function _GoodUiInfolayerContent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "expansionBlue";
            if(_loc3_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.percentWidth = 80;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "producerText";
            if(_loc3_ || Boolean(this))
            {
               addr52:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
               this.producerText = _loc1_;
               if(_loc3_)
               {
                  addr79:
                  BindingManager.executeBindings(this,"producerText",this.producerText);
               }
               §§goto(addr85);
            }
            §§goto(addr79);
         }
         addr85:
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr47);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr47:
            _loc1_.mxmlContent = [this._GoodUiInfolayerContent_BriskImageDynaLib2_c(),this._GoodUiInfolayerContent_LocaLabel4_i(),this._GoodUiInfolayerContent_LocaLabel5_i()];
            if(_loc3_)
            {
               _loc1_.id = "consumerGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr96);
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            this.consumerGroup = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr90:
               BindingManager.executeBindings(this,"consumerGroup",this.consumerGroup);
            }
            §§goto(addr96);
         }
         addr96:
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "infoLabelLeft";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.percentWidth = 80;
         if(!_loc3_)
         {
            _loc1_.id = "consumerTextLabel";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr73:
            this.consumerTextLabel = _loc1_;
            if(!_loc3_)
            {
               addr78:
               BindingManager.executeBindings(this,"consumerTextLabel",this.consumerTextLabel);
            }
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _GoodUiInfolayerContent_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "expansionBlue";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 80;
               if(!_loc2_)
               {
                  _loc1_.id = "consumerText";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     addr74:
                     this.consumerText = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr85);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"consumerText",this.consumerText);
         addr85:
         return _loc1_;
      }
      
      private function _GoodUiInfolayerContent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || Boolean(this))
                  {
                     addr84:
                     §§push(0);
                     if(_loc2_ || _loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Boolean
                        {
                           return specialGroup.visible;
                        },null,"_GoodUiInfolayerContent_BriskImageDynaLib1.visible");
                        if(_loc2_)
                        {
                        }
                        addr91:
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return specialGroup.includeInLayout;
                     },null,"_GoodUiInfolayerContent_BriskImageDynaLib1.includeInLayout");
                     §§goto(addr91);
                  }
                  §§goto(addr93);
               }
               §§goto(addr80);
            }
            §§push(§§newactivation());
            if(_loc2_ || _loc1_)
            {
               addr80:
               §§push(§§pop().§§slot[1]);
               if(_loc2_)
               {
                  §§goto(addr84);
                  §§push(1);
               }
               §§goto(addr93);
            }
         }
         addr93:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get consumerGroup() : VGroup
      {
         return this._308835287consumerGroup;
      }
      
      public function set consumerGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._308835287consumerGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._308835287consumerGroup = param1;
                  if(_loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"consumerGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get consumerText() : LocaLabel
      {
         return this._840871357consumerText;
      }
      
      public function set consumerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._840871357consumerText;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._840871357consumerText = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"consumerText",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get consumerTextLabel() : LocaLabel
      {
         return this._450047601consumerTextLabel;
      }
      
      public function set consumerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._450047601consumerTextLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._450047601consumerTextLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"consumerTextLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get producerGroup() : VGroup
      {
         return this._1461658125producerGroup;
      }
      
      public function set producerGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1461658125producerGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1461658125producerGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"producerGroup",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get producerText() : LocaLabel
      {
         return this._601714655producerText;
      }
      
      public function set producerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._601714655producerText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._601714655producerText = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"producerText",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get producerTextLabel() : LocaLabel
      {
         return this._1458228651producerTextLabel;
      }
      
      public function set producerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1458228651producerTextLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1458228651producerTextLabel = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"producerTextLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get specialGroup() : VGroup
      {
         return this._1286778554specialGroup;
      }
      
      public function set specialGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1286778554specialGroup;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1286778554specialGroup = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get specialtextLabel() : LocaLabel
      {
         return this._1615133998specialtextLabel;
      }
      
      public function set specialtextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1615133998specialtextLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1615133998specialtextLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialtextLabel",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

