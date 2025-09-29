package net.bigpoint.cityrama.view.common.components
{
   import com.greensock.TweenMax;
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.mastery.MasteryComponentVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class MasteryComponent extends Group implements IBindingClient
   {
      public static const SHOW_MASTERY_INFOLAYER:String = "SHOW_MASTERY_INFOLAYER";
      
      public static const HIDE_MASTERY_INFOLAYER:String = "HIDE_MASTERY_INFOLAYER";
      
      public static const COLLECT_MASTERY_CLICKED:String = "COLLECT_MASTERY_CLICKED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         SHOW_MASTERY_INFOLAYER = "SHOW_MASTERY_INFOLAYER";
         if(_loc1_)
         {
            HIDE_MASTERY_INFOLAYER = "HIDE_MASTERY_INFOLAYER";
            if(!(_loc2_ && MasteryComponent))
            {
               COLLECT_MASTERY_CLICKED = "COLLECT_MASTERY_CLICKED";
               if(_loc1_)
               {
               }
            }
            §§goto(addr50);
         }
      }
      
      public static const INSTANT_FINISH_MASTERY:String = "INSTANT_FINISH_MASTERY";
      
      addr50:
      
      private var _1271589544buyButton:DynamicPlusButton;
      
      private var _1434885828buyInstantGroup:VGroup;
      
      private var _1438983993buyInstantLabel:LocaLabel;
      
      private var _1932038916collectButton:MultistateButton;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _96419224masteryGroup:VGroup;
      
      private var _85291001masteryStar0:BriskImageDynaLib;
      
      private var _85291000masteryStar1:BriskImageDynaLib;
      
      private var _85290999masteryStar2:BriskImageDynaLib;
      
      private var _85290998masteryStar3:BriskImageDynaLib;
      
      private var _85290997masteryStar4:BriskImageDynaLib;
      
      private var _1131509414progressBar:SlimProgressBarComponent;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _1844912971upgradeIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:MasteryComponentVo;
      
      private var _dataChanged:Boolean;
      
      private var _starIcons:Vector.<BriskImageDynaLib>;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function MasteryComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(!(_loc4_ && _loc1_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || _loc2_)
               {
                  addr173:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc4_ && _loc3_))
                  {
                     addr190:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return MasteryComponent[param1];
                     },bindings,watchers);
                     if(!_loc4_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                        }
                        addr235:
                        this.mxmlContent = [this._MasteryComponent_HGroup1_c(),this._MasteryComponent_UiInfolayerAlignmentLine1_i()];
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        addr253:
                        loop0:
                        while(true)
                        {
                           §§push(§§newactivation());
                           loop1:
                           while(true)
                           {
                              §§push(§§pop().§§slot[4]);
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 while(true)
                                 {
                                    if(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(_loc4_)
                                       {
                                          continue loop0;
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ || _loc1_))
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(uint(§§pop() + 1));
                                       if(!_loc3_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ || _loc1_))
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(!_loc4_)
                                       {
                                          continue loop0;
                                       }
                                    }
                                    return;
                                 }
                              }
                           }
                        }
                     }
                     addr250:
                     i = 0;
                     §§goto(addr253);
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr235);
               }
               addr60:
               this.mx_internal::_watchers = [];
               if(!_loc4_)
               {
                  addr65:
                  this.mx_internal::_bindingsByDestination = {};
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(!_loc4_)
                     {
                        super();
                        if(_loc3_ || Boolean(this))
                        {
                           mx_internal::_document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           addr138:
                           if(_watcherSetupUtil == null)
                           {
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr250);
                              }
                              §§goto(addr235);
                           }
                           §§goto(addr190);
                        }
                        addr170:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§goto(addr173);
                        }
                        §§goto(addr190);
                     }
                     addr125:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        addr128:
                        §§pop().§§slot[3] = this;
                        if(_loc3_ || _loc1_)
                        {
                           §§goto(addr138);
                        }
                        §§goto(addr190);
                     }
                  }
                  addr98:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§pop().§§slot[1] = this._MasteryComponent_bindingsSetup();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc2_)
                        {
                           §§pop().§§slot[2] = [];
                           if(_loc4_)
                           {
                           }
                           §§goto(addr138);
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr125);
                  }
                  §§goto(addr128);
               }
               §§goto(addr173);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc1_))
               {
                  §§goto(addr60);
               }
               §§goto(addr98);
            }
            §§goto(addr65);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_MasteryComponentWatcherSetupUtil");
         if(!(_loc4_ && _loc1_))
         {
            §§goto(addr170);
         }
         §§goto(addr173);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            MasteryComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:MasteryComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc2_ || _loc3_)
               {
                  this._data = param1;
                  if(!_loc3_)
                  {
                     this._dataChanged = true;
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         invalidateProperties();
         addr52:
      }
      
      override protected function commitProperties() : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc1_:* = false;
         var _loc2_:* = false;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:BriskImageDynaLib = null;
         if(!_loc8_)
         {
            super.commitProperties();
            if(_loc9_)
            {
               §§push(this._dataChanged);
               if(!_loc8_)
               {
                  if(§§pop())
                  {
                     if(_loc9_)
                     {
                        this._dataChanged = false;
                        if(_loc9_)
                        {
                           §§push(true);
                           if(_loc9_ || Boolean(this))
                           {
                              _loc1_ = §§pop();
                              addr297:
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 §§push(false);
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                 }
                                 addr192:
                                 if(§§pop())
                                 {
                                    if(_loc9_ || _loc2_)
                                    {
                                       §§pop();
                                       if(_loc9_)
                                       {
                                          §§push(_loc1_);
                                          if(_loc9_ || Boolean(this))
                                          {
                                          }
                                          addr423:
                                          if(§§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                addr426:
                                                §§push(this.buyButton);
                                                if(_loc9_ || Boolean(_loc3_))
                                                {
                                                   §§push(false);
                                                   if(_loc9_ || _loc1_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      addr592:
                                                      if(_loc9_)
                                                      {
                                                         addr446:
                                                         §§push(this.upgradeIcon);
                                                         if(!_loc8_)
                                                         {
                                                            addr546:
                                                            addr596:
                                                            addr597:
                                                            addr450:
                                                            §§push("mastery_lock_icon");
                                                            if(!(_loc8_ && _loc1_))
                                                            {
                                                               addr458:
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(_loc9_ || _loc2_)
                                                               {
                                                               }
                                                               addr543:
                                                               §§push(this.upgradeIcon);
                                                            }
                                                            §§pop().dynaBmpSourceName = §§pop();
                                                            if(_loc9_)
                                                            {
                                                               addr549:
                                                               addr550:
                                                               if(_loc3_ < 4)
                                                               {
                                                                  if(!_loc8_)
                                                                  {
                                                                     addr554:
                                                                     §§push(this.infoLabel);
                                                                     if(_loc9_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.progress.normal"));
                                                                        if(_loc9_ || _loc1_)
                                                                        {
                                                                           §§pop().text = §§pop();
                                                                           if(_loc9_ || _loc2_)
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     addr589:
                                                                     §§pop().text = §§pop();
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(this.infoLabel);
                                                               }
                                                               §§goto(addr589);
                                                               §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.progress.final"));
                                                            }
                                                            for each(_loc5_ in this.starIcons)
                                                            {
                                                               if(!(_loc8_ && Boolean(this)))
                                                               {
                                                                  §§push(_loc4_ < _loc3_);
                                                                  if(_loc9_)
                                                                  {
                                                                     addr642:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc9_ || Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                        addr641:
                                                                        §§push(!§§pop());
                                                                     }
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc8_ && Boolean(this)))
                                                                        {
                                                                           _loc5_.dynaBmpSourceName = "mastery_star_blue";
                                                                           if(_loc8_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        _loc5_.dynaBmpSourceName = "mastery_star_grey";
                                                                        if(_loc8_ && _loc1_)
                                                                        {
                                                                           continue;
                                                                        }
                                                                     }
                                                                     _loc4_++;
                                                                     continue;
                                                                  }
                                                                  §§pop();
                                                                  if(!(_loc9_ || Boolean(this)))
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                               §§push(_loc1_);
                                                               if(_loc9_)
                                                               {
                                                                  §§goto(addr641);
                                                               }
                                                               §§goto(addr642);
                                                            }
                                                         }
                                                         §§goto(addr546);
                                                         §§push("upgrade_icon");
                                                      }
                                                      §§push(0);
                                                      if(!_loc8_)
                                                      {
                                                         _loc4_ = §§pop();
                                                         §§goto(addr596);
                                                      }
                                                      §§goto(addr597);
                                                   }
                                                   else
                                                   {
                                                      addr506:
                                                      §§pop().visible = §§pop();
                                                      if(_loc9_ || Boolean(_loc3_))
                                                      {
                                                         §§push(this.buyButton);
                                                         if(_loc9_ || _loc1_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                addr539:
                                                §§pop().priceToConfirm = this._data.instantFinishPrice;
                                                addr537:
                                                if(!_loc8_)
                                                {
                                                   §§goto(addr543);
                                                }
                                             }
                                             §§goto(addr592);
                                          }
                                          else
                                          {
                                             §§push(this.buyButton);
                                             if(!(_loc8_ && _loc1_))
                                             {
                                                §§push(true);
                                                if(!_loc8_)
                                                {
                                                   §§goto(addr506);
                                                }
                                                addr532:
                                                §§pop().showPlus = §§pop();
                                                if(_loc9_)
                                                {
                                                   addr535:
                                                   §§goto(addr537);
                                                   §§push(this.buyButton);
                                                }
                                                §§goto(addr592);
                                             }
                                          }
                                          addr523:
                                          §§push(this._data);
                                          if(_loc9_)
                                          {
                                             §§goto(addr532);
                                             §§push(§§pop().amountRC < this._data.instantFinishPrice);
                                          }
                                          §§goto(addr539);
                                       }
                                    }
                                 }
                                 addr220:
                                 if(§§pop())
                                 {
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                       addr228:
                                       §§push(this.upgradeIcon);
                                       if(!_loc8_)
                                       {
                                          §§push("mastery_star_icon");
                                          if(_loc9_ || Boolean(this))
                                          {
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(_loc9_ || _loc1_)
                                             {
                                                §§push(this.collectButton);
                                                if(_loc9_)
                                                {
                                                   addr358:
                                                   §§push(this.collectButton);
                                                   if(_loc9_ || Boolean(_loc3_))
                                                   {
                                                      §§push(true);
                                                      if(!(_loc8_ && _loc1_))
                                                      {
                                                         §§push(§§pop());
                                                         if(!(_loc8_ && Boolean(_loc3_)))
                                                         {
                                                            var _loc6_:* = §§pop();
                                                            addr361:
                                                            if(_loc9_ || _loc2_)
                                                            {
                                                               §§pop().includeInLayout = §§pop();
                                                               if(!_loc8_)
                                                               {
                                                                  §§push(_loc6_);
                                                                  if(_loc9_)
                                                                  {
                                                                     if(_loc9_)
                                                                     {
                                                                        §§pop().visible = §§pop();
                                                                        if(_loc8_)
                                                                        {
                                                                        }
                                                                        §§goto(addr535);
                                                                     }
                                                                     addr364:
                                                                     §§pop().visible = §§pop();
                                                                     if(_loc8_)
                                                                     {
                                                                     }
                                                                     §§goto(addr549);
                                                                  }
                                                                  addr363:
                                                                  §§goto(addr364);
                                                               }
                                                               addr362:
                                                               §§goto(addr363);
                                                               §§push(_loc6_);
                                                            }
                                                            §§pop().includeInLayout = §§pop();
                                                            §§goto(addr362);
                                                         }
                                                         addr360:
                                                         _loc6_ = §§pop();
                                                         §§goto(addr361);
                                                      }
                                                      addr359:
                                                      §§goto(addr360);
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr359);
                                                   §§push(false);
                                                }
                                             }
                                             this.masteryGroup.visible = this.masteryGroup.includeInLayout = true;
                                             if(!_loc8_)
                                             {
                                                addr382:
                                                if(this._data)
                                                {
                                                   if(_loc8_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr549);
                                                }
                                             }
                                             §§goto(addr546);
                                          }
                                          §§goto(addr458);
                                       }
                                       §§goto(addr450);
                                    }
                                    addr493:
                                    §§goto(addr592);
                                 }
                                 else
                                 {
                                    §§push(this.collectButton);
                                 }
                                 §§goto(addr358);
                                 §§push(this.collectButton);
                              }
                              §§push(this.buyButton);
                              if(!_loc8_)
                              {
                                 §§push(false);
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    §§pop().visible = §§pop();
                                    if(!(_loc8_ && _loc1_))
                                    {
                                       this.masteryGroup.visible = this.masteryGroup.includeInLayout = false;
                                       if(_loc9_)
                                       {
                                       }
                                       §§goto(addr493);
                                    }
                                 }
                                 §§goto(addr532);
                              }
                              §§goto(addr523);
                           }
                           addr212:
                           §§push(!§§pop());
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              §§goto(addr220);
                           }
                           §§goto(addr423);
                        }
                        addr422:
                        §§goto(addr423);
                        §§push(_loc1_);
                     }
                     §§push(this.infoLabel);
                     if(_loc9_ || _loc1_)
                     {
                        §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.mastery.unlocks",[this._data.masteryUnlockLevel]));
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§pop().text = §§pop();
                           if(!_loc8_)
                           {
                              §§goto(addr493);
                           }
                           else
                           {
                              §§goto(addr535);
                           }
                        }
                        §§goto(addr589);
                     }
                     §§goto(addr549);
                  }
                  §§goto(addr678);
               }
               _loc2_ = §§pop();
               if(!(_loc8_ && _loc2_))
               {
                  §§push(0);
                  if(!(_loc8_ && _loc2_))
                  {
                     §§push(§§pop());
                     if(_loc9_)
                     {
                        _loc3_ = §§pop();
                        if(_loc9_ || Boolean(_loc3_))
                        {
                           §§push(this._data);
                           if(_loc9_)
                           {
                              if(§§pop())
                              {
                                 if(_loc9_)
                                 {
                                    §§push(this._data);
                                    if(!(_loc8_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop().masteryLocked);
                                       if(!_loc8_)
                                       {
                                          §§push(§§pop());
                                          if(_loc9_)
                                          {
                                          }
                                          addr184:
                                          §§push(§§pop());
                                          if(_loc8_ && Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr192);
                                       }
                                       _loc1_ = §§pop();
                                       if(_loc9_ || _loc2_)
                                       {
                                          §§push(this._data);
                                          if(_loc8_ && _loc2_)
                                          {
                                          }
                                       }
                                    }
                                    §§goto(addr382);
                                 }
                                 §§goto(addr297);
                              }
                              addr176:
                              §§push(_loc2_);
                              if(_loc9_ || _loc1_)
                              {
                                 §§goto(addr184);
                              }
                              §§goto(addr212);
                           }
                           §§push(§§pop().currentMasteryIndex);
                           if(_loc9_ || _loc1_)
                           {
                           }
                           §§goto(addr550);
                        }
                        §§goto(addr535);
                     }
                     §§push(§§pop());
                     if(!(_loc8_ && Boolean(this)))
                     {
                        _loc3_ = §§pop();
                        if(_loc9_)
                        {
                           §§push(this._data);
                           if(_loc9_ || _loc1_)
                           {
                              §§push(§§pop().readyToCollect);
                              if(!_loc8_)
                              {
                                 §§push(§§pop());
                                 if(_loc9_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc9_ || Boolean(this))
                                    {
                                       §§goto(addr176);
                                    }
                                    §§goto(addr426);
                                 }
                                 §§goto(addr192);
                              }
                              §§goto(addr184);
                           }
                           §§goto(addr382);
                        }
                        §§goto(addr228);
                     }
                     §§goto(addr549);
                  }
                  §§goto(addr546);
               }
               §§goto(addr554);
            }
            §§push(this.collectButton);
            if(!_loc8_)
            {
               §§pop().label = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.button.reward.capital");
               if(!(_loc9_ || _loc1_))
               {
                  addr403:
                  §§push(this.progressBar);
                  §§push(this._data.currentProgress);
                  if(!_loc8_)
                  {
                     §§push(§§pop() / this._data.targetProgress);
                  }
                  §§pop().progress = §§pop();
                  if(!(_loc8_ && _loc2_))
                  {
                     §§goto(addr422);
                  }
                  §§goto(addr554);
               }
               addr678:
               return;
            }
            §§goto(addr192);
            §§goto(addr549);
         }
         this.buyInstantLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.instant",[this._data.instantFinishPrice]);
         if(_loc9_)
         {
            §§goto(addr403);
         }
         §§goto(addr446);
      }
      
      private function get starIcons() : Vector.<BriskImageDynaLib>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this._starIcons == null)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr73);
         }
         this._starIcons = new <BriskImageDynaLib>[this.masteryStar0,this.masteryStar1,this.masteryStar2,this.masteryStar3,this.masteryStar4];
         addr73:
         return this._starIcons;
      }
      
      private function masteryGroupRollOverHandler(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            param1.stopPropagation();
         }
         var _loc2_:* = -1;
         var _loc3_:* = param1.currentTarget;
         if(!_loc4_)
         {
            if(this.masteryStar0 === _loc3_)
            {
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§push(0);
                  if(_loc4_)
                  {
                  }
               }
               else
               {
                  addr156:
                  §§push(3);
                  if(_loc4_ && Boolean(_loc3_))
                  {
                     addr177:
                  }
               }
            }
            else if(this.masteryStar1 === _loc3_)
            {
               if(!_loc5_)
               {
                  §§goto(addr156);
               }
            }
            else
            {
               if(this.masteryStar2 === _loc3_)
               {
                  if(!_loc4_)
                  {
                     §§push(2);
                     if(!(_loc5_ || Boolean(_loc2_)))
                     {
                        §§goto(addr177);
                     }
                     else
                     {
                        addr149:
                     }
                  }
               }
               else if(this.masteryStar3 === _loc3_)
               {
                  if(_loc5_)
                  {
                     §§goto(addr156);
                  }
               }
               else if(this.masteryStar4 !== _loc3_)
               {
                  §§push(5);
               }
               §§push(4);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§goto(addr177);
               }
            }
            §§goto(addr182);
         }
         §§push(1);
         if(_loc4_ && Boolean(_loc3_))
         {
            §§goto(addr149);
         }
         addr182:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(0);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     _loc2_ = §§pop();
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     break loop0;
                  }
                  addr87:
                  _loc2_ = §§pop();
                  if(!_loc4_)
                  {
                     break;
                  }
                  TweenMax.to(param1.currentTarget,1,{"glowFilter":{
                     "color":1821182,
                     "alpha":1,
                     "blurX":4,
                     "blurY":4,
                     "strength":4
                  }});
                  addr203:
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     addr235:
                     dispatchEvent(new ShowMasteryInfolayerEvent(_loc2_));
                  }
                  break loop0;
               case 1:
                  §§push(1);
                  if(_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(_loc4_)
                     {
                     }
                     break;
                  }
                  continue;
               case 2:
                  §§push(2);
                  if(_loc4_ && Boolean(param1))
                  {
                     addr74:
                     _loc2_ = §§pop();
                     if(!_loc4_)
                     {
                        break;
                     }
                     break loop0;
                  }
                  _loc2_ = §§pop();
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     break;
                  }
                  §§goto(addr203);
                  break;
               case 3:
                  §§push(3);
                  if(!_loc4_)
                  {
                     §§goto(addr74);
                  }
                  else
                  {
                     §§goto(addr87);
                  }
               case 4:
                  §§push(4);
                  if(_loc4_ && Boolean(_loc3_))
                  {
                     continue;
                  }
                  §§goto(addr87);
            }
            if(this._data.currentMasteryIndex <= _loc2_)
            {
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§goto(addr87);
               }
            }
            §§goto(addr235);
         }
      }
      
      private function masteryGroupRollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            TweenMax.to(param1.currentTarget,1,{"glowFilter":{
               "color":65535,
               "alpha":0,
               "blurX":0,
               "blurY":0,
               "strength":1
            }});
            if(!_loc2_)
            {
               param1.stopPropagation();
               if(_loc3_ || Boolean(param1))
               {
                  dispatchEvent(new Event(HIDE_MASTERY_INFOLAYER));
               }
            }
         }
      }
      
      private function collectButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            param1.stopPropagation();
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr41);
         }
         dispatchEvent(new Event(COLLECT_MASTERY_CLICKED));
         addr41:
      }
      
      private function buyButton_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this._data);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(this._data);
                     if(_loc4_)
                     {
                     }
                     addr77:
                     §§push(§§pop().readyToCollect);
                     if(_loc3_)
                     {
                        addr76:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           this.masteryGroup.visible = this.masteryGroup.includeInLayout = false;
                           addr80:
                           if(!_loc4_)
                           {
                              this.buyInstantGroup.visible = this.buyInstantGroup.includeInLayout = true;
                           }
                        }
                     }
                  }
               }
            }
            §§push(§§pop().masteryLocked);
            if(_loc3_ || _loc3_)
            {
               §§push(!§§pop());
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr77);
            }
            if(§§pop())
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§pop();
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr77);
                     §§push(this._data);
                  }
                  §§goto(addr80);
               }
               §§goto(addr76);
            }
            §§goto(addr77);
         }
      }
      
      private function buyButton_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this._data);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(this._data);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(§§pop().masteryLocked);
                        if(!_loc4_)
                        {
                           §§push(!§§pop());
                           if(!_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§pop();
                                    addr75:
                                    if(_loc3_ || Boolean(param1))
                                    {
                                       §§push(this._data);
                                    }
                                    this.masteryGroup.visible = this.masteryGroup.includeInLayout = true;
                                    if(!_loc4_)
                                    {
                                       addr95:
                                       this.buyInstantGroup.visible = this.buyInstantGroup.includeInLayout = false;
                                    }
                                 }
                              }
                           }
                           addr72:
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr75);
                              }
                              §§goto(addr95);
                           }
                        }
                        addr71:
                        §§goto(addr72);
                        §§push(!§§pop());
                     }
                  }
               }
            }
            §§push(§§pop().readyToCollect);
            if(!_loc4_)
            {
               §§goto(addr71);
            }
            §§goto(addr72);
         }
      }
      
      private function instantFinishClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            dispatchEvent(new Event(INSTANT_FINISH_MASTERY));
         }
      }
      
      private function _MasteryComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalAlign = "top";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.width = 218;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._MasteryComponent_Group2_c(),this._MasteryComponent_VGroup1_i(),this._MasteryComponent_MultistateButton1_i(),this._MasteryComponent_VGroup2_i(),this._MasteryComponent_DynamicPlusButton1_i()];
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr87);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         addr87:
         return _loc1_;
      }
      
      private function _MasteryComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 31;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr66);
         }
         _loc1_.height = 36;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._MasteryComponent_BriskImageDynaLib1_i()];
            if(_loc3_)
            {
               §§goto(addr66);
            }
            addr66:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr76:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _MasteryComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr74:
            this.upgradeIcon = _loc1_;
            if(_loc3_)
            {
               addr79:
               BindingManager.executeBindings(this,"upgradeIcon",this.upgradeIcon);
            }
            §§goto(addr85);
         }
         _loc1_.id = "upgradeIcon";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr85:
                  return _loc1_;
               }
            }
            §§goto(addr74);
         }
         §§goto(addr79);
      }
      
      private function _MasteryComponent_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 2;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr83:
                     _loc1_.id = "masteryGroup";
                     if(_loc3_)
                     {
                     }
                     BindingManager.executeBindings(this,"masteryGroup",this.masteryGroup);
                  }
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._MasteryComponent_Group3_c(),this._MasteryComponent_Group4_c(),this._MasteryComponent_LocaLabel1_i()];
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr83);
                  }
               }
               §§goto(addr131);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr131);
         }
         this.masteryGroup = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr83);
         }
         addr131:
         return _loc1_;
      }
      
      private function _MasteryComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr71:
            _loc1_.document = this;
            §§goto(addr74);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._MasteryComponent_HGroup2_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr74:
               return _loc1_;
            }
         }
         §§goto(addr71);
      }
      
      private function _MasteryComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 1;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._MasteryComponent_BriskImageDynaLib2_i(),this._MasteryComponent_BriskImageDynaLib3_i(),this._MasteryComponent_BriskImageDynaLib4_i(),this._MasteryComponent_BriskImageDynaLib5_i(),this._MasteryComponent_BriskImageDynaLib6_i()];
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr59:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _MasteryComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.addEventListener("rollOver",this.__masteryStar0_rollOver);
               if(_loc2_ || _loc3_)
               {
                  _loc1_.addEventListener("rollOut",this.__masteryStar0_rollOut);
                  if(_loc3_)
                  {
                  }
                  addr60:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr98);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr92);
            }
            _loc1_.id = "masteryStar0";
            if(!_loc3_)
            {
               §§goto(addr60);
            }
            §§goto(addr92);
         }
         this.masteryStar0 = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr92:
            BindingManager.executeBindings(this,"masteryStar0",this.masteryStar0);
            §§goto(addr98);
         }
         addr98:
         return _loc1_;
      }
      
      public function __masteryStar0_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __masteryStar0_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.addEventListener("rollOver",this.__masteryStar1_rollOver);
         if(_loc2_)
         {
            _loc1_.addEventListener("rollOut",this.__masteryStar1_rollOut);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr87);
         }
         _loc1_.id = "masteryStar1";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr92);
         }
         addr87:
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr92:
            this.masteryStar1 = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"masteryStar1",this.masteryStar1);
            }
         }
         addr108:
         return _loc1_;
      }
      
      public function __masteryStar1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __masteryStar1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.addEventListener("rollOver",this.__masteryStar2_rollOver);
         if(!_loc2_)
         {
            _loc1_.addEventListener("rollOut",this.__masteryStar2_rollOut);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr56);
            }
            §§goto(addr61);
         }
         addr56:
         _loc1_.id = "masteryStar2";
         if(!_loc2_)
         {
            addr61:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr93);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr83:
            this.masteryStar2 = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"masteryStar2",this.masteryStar2);
         return _loc1_;
      }
      
      public function __masteryStar2_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __masteryStar2_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr99);
         }
         _loc1_.addEventListener("rollOver",this.__masteryStar3_rollOver);
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.addEventListener("rollOut",this.__masteryStar3_rollOut);
            if(_loc3_)
            {
               _loc1_.id = "masteryStar3";
               if(!(_loc2_ && _loc3_))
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
               }
            }
            this.masteryStar3 = _loc1_;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"masteryStar3",this.masteryStar3);
         addr99:
         return _loc1_;
      }
      
      public function __masteryStar3_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __masteryStar3_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.addEventListener("rollOver",this.__masteryStar4_rollOver);
               if(_loc3_)
               {
                  _loc1_.addEventListener("rollOut",this.__masteryStar4_rollOut);
                  if(_loc3_)
                  {
                     _loc1_.id = "masteryStar4";
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         this.masteryStar4 = _loc1_;
         if(_loc3_)
         {
            addr78:
            BindingManager.executeBindings(this,"masteryStar4",this.masteryStar4);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      public function __masteryStar4_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __masteryStar4_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 15;
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            §§goto(addr43);
         }
         addr43:
         _loc1_.mxmlContent = [this._MasteryComponent_SlimProgressBarComponent1_i()];
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _MasteryComponent_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.progress = 0;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            _loc1_.id = "progressBar";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
            this.progressBar = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"progressBar",this.progressBar);
         addr89:
         return _loc1_;
      }
      
      private function _MasteryComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "residentialProgressComment";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr51);
            }
            _loc1_.maxDisplayedLines = 2;
            if(!_loc3_)
            {
               _loc1_.id = "infoLabel";
               if(!_loc3_)
               {
                  addr51:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr63:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr84);
                  }
                  this.infoLabel = _loc1_;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr63);
         }
         BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
         addr84:
         return _loc1_;
      }
      
      private function _MasteryComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.visible = false;
            if(!_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.showSparkle = true;
                  if(_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc2_)
                     {
                        _loc1_.addEventListener("click",this.__collectButton_click);
                        if(_loc2_)
                        {
                           _loc1_.addEventListener("rollOver",this.__collectButton_rollOver);
                           if(_loc2_ || _loc2_)
                           {
                              _loc1_.addEventListener("rollOut",this.__collectButton_rollOut);
                              if(_loc2_ || Boolean(this))
                              {
                              }
                           }
                           addr114:
                           BindingManager.executeBindings(this,"collectButton",this.collectButton);
                           §§goto(addr120);
                        }
                     }
                  }
               }
               addr99:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr120:
                  return _loc1_;
               }
               this.collectButton = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr114);
            }
            _loc1_.id = "collectButton";
            if(_loc2_)
            {
               §§goto(addr99);
            }
            §§goto(addr114);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr99);
         }
         §§goto(addr114);
      }
      
      public function __collectButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.collectButton_clickHandler(param1);
         }
      }
      
      public function __collectButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.masteryGroupRollOverHandler(param1);
         }
      }
      
      public function __collectButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.masteryGroupRollOutHandler(param1);
         }
      }
      
      private function _MasteryComponent_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 60;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.visible = false;
                  if(!_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(!_loc2_)
                        {
                           _loc1_.horizontalAlign = "center";
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.mxmlContent = [this._MasteryComponent_LocaLabel2_i()];
                              if(_loc2_)
                              {
                              }
                           }
                           §§goto(addr122);
                        }
                        §§goto(addr116);
                     }
                  }
               }
               §§goto(addr106);
            }
            §§goto(addr89);
         }
         _loc1_.id = "buyInstantGroup";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr106);
         }
         addr89:
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            addr106:
            this.buyInstantGroup = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr116:
               BindingManager.executeBindings(this,"buyInstantGroup",this.buyInstantGroup);
            }
            §§goto(addr122);
         }
         addr122:
         return _loc1_;
      }
      
      private function _MasteryComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxWidth = 110;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.width = 110;
               if(_loc3_ || _loc3_)
               {
               }
            }
            _loc1_.maxDisplayedLines = 4;
            if(!_loc2_)
            {
               _loc1_.styleName = "residentialProgressComment";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "buyInstantLabel";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr94:
                     this.buyInstantLabel = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr105);
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr94);
         }
         addr99:
         BindingManager.executeBindings(this,"buyInstantLabel",this.buyInstantLabel);
         addr105:
         return _loc1_;
      }
      
      private function _MasteryComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!_loc2_)
         {
            _loc1_.width = 40;
            if(_loc3_ || _loc3_)
            {
               _loc1_.useConfirmation = true;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(!_loc2_)
                  {
                     _loc1_.iconLibName = "gui_resources_icons";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr126);
                     }
                     addr104:
                     _loc1_.id = "buyButton";
                     if(!(_loc2_ && _loc2_))
                     {
                        addr114:
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              §§goto(addr126);
                           }
                        }
                     }
                     §§goto(addr126);
                  }
                  addr141:
                  BindingManager.executeBindings(this,"buyButton",this.buyButton);
                  §§goto(addr126);
               }
               §§goto(addr92);
            }
            _loc1_.addEventListener("rollOver",this.__buyButton_rollOver);
            if(_loc3_ || Boolean(this))
            {
               _loc1_.addEventListener("rollOut",this.__buyButton_rollOut);
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr114);
            }
            addr92:
            _loc1_.addEventListener("click",this.__buyButton_click);
            if(_loc3_ || _loc3_)
            {
               §§goto(addr104);
            }
            §§goto(addr126);
         }
         this.buyButton = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr141);
         }
         addr126:
         _loc1_.document = this;
         if(_loc2_ && Boolean(this))
         {
         }
         return _loc1_;
      }
      
      public function __buyButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.buyButton_rollOverHandler(param1);
         }
      }
      
      public function __buyButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.buyButton_rollOutHandler(param1);
         }
      }
      
      public function __buyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.instantFinishClickHandler(param1);
         }
      }
      
      private function _MasteryComponent_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 40;
            if(!_loc2_)
            {
               _loc1_.top = 30;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr109);
            }
            §§goto(addr57);
         }
         _loc1_.right = 40;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr57);
         }
         addr57:
         _loc1_.lineId = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr109);
         }
         this.uiInfolayerAlignmentLine = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr109);
         }
         addr109:
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         return _loc1_;
      }
      
      private function _MasteryComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_ && _loc2_)
               {
               }
               addr70:
               return §§pop().§§slot[1];
               addr69:
            }
            addr68:
            §§goto(addr69);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc3_))
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr68);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get buyButton() : DynamicPlusButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1271589544buyButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1271589544buyButton = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyInstantGroup() : VGroup
      {
         return this._1434885828buyInstantGroup;
      }
      
      public function set buyInstantGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1434885828buyInstantGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1434885828buyInstantGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyInstantGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyInstantLabel() : LocaLabel
      {
         return this._1438983993buyInstantLabel;
      }
      
      public function set buyInstantLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1438983993buyInstantLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1438983993buyInstantLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyInstantLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collectButton() : MultistateButton
      {
         return this._1932038916collectButton;
      }
      
      public function set collectButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1932038916collectButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1932038916collectButton = param1;
                  if(!_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1213523686infoLabel = param1;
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
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryGroup() : VGroup
      {
         return this._96419224masteryGroup;
      }
      
      public function set masteryGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._96419224masteryGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._96419224masteryGroup = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar0() : BriskImageDynaLib
      {
         return this._85291001masteryStar0;
      }
      
      public function set masteryStar0(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85291001masteryStar0;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._85291001masteryStar0 = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar0",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar1() : BriskImageDynaLib
      {
         return this._85291000masteryStar1;
      }
      
      public function set masteryStar1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85291000masteryStar1;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._85291000masteryStar1 = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar1",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar2() : BriskImageDynaLib
      {
         return this._85290999masteryStar2;
      }
      
      public function set masteryStar2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85290999masteryStar2;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar2",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._85290999masteryStar2 = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr58);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar3() : BriskImageDynaLib
      {
         return this._85290998masteryStar3;
      }
      
      public function set masteryStar3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85290998masteryStar3;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._85290998masteryStar3 = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar3",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar4() : BriskImageDynaLib
      {
         return this._85290997masteryStar4;
      }
      
      public function set masteryStar4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85290997masteryStar4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar4",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._85290997masteryStar4 = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : SlimProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1131509414progressBar = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeIcon() : BriskImageDynaLib
      {
         return this._1844912971upgradeIcon;
      }
      
      public function set upgradeIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844912971upgradeIcon;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1844912971upgradeIcon = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeIcon",_loc2_,param1));
               }
            }
         }
      }
   }
}

