package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.model.professionals.ProfessionalLevelUpLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SpecialistSlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ProfessionalLevelUpMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const EVENT_ACCEPT:String = "EVENT_ACCEPT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         EVENT_ACCEPT = "EVENT_ACCEPT";
         if(_loc1_)
         {
         }
         §§goto(addr49);
      }
      
      public static const EVENT_DECLINE:String = "EVENT_DECLINE";
      
      if(_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      addr49:
      
      public var _ProfessionalLevelUpMiniLayer_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _1600068152declineButton:MultistateButton;
      
      private var _1664451042layerText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _119892632minilayerFlavor:LocaLabel;
      
      private var _1845183867newSpec:BriskImageDynaLib;
      
      private var _1421216316newSpecGroup:HGroup;
      
      private var _1795780411professionalSlot:SpecialistSlotComponent;
      
      private var _2133501048specText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalLevelUpLayerVo;
      
      private var _dirty:Boolean;
      
      private const STATE_SKILLP:String = "skillpointsonly";
      
      private const STATE_SPEC:String = "canbespec";
      
      private const STATE_HERO:String = "hero";
      
      private var _layerState:String = "";
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProfessionalLevelUpMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc1_)
         {
            §§push(null);
            if(_loc4_ || _loc1_)
            {
               §§pop().§§slot[3] = §§pop();
               addr90:
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                  }
               }
               mx_internal::_document = this;
               if(!(_loc3_ && _loc1_))
               {
                  addr104:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§pop().§§slot[1] = this._ProfessionalLevelUpMiniLayer_bindingsSetup();
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr219:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_ || _loc2_)
                     {
                        addr241:
                        this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProfessionalLevelUpMiniLayer_Array1_c);
                        if(_loc4_)
                        {
                        }
                        addr257:
                        i = 0;
                        addr260:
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
                                 while(true)
                                 {
                                    if(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(!_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc4_ || _loc1_))
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(_loc4_)
                                       {
                                          break;
                                       }
                                    }
                                    return;
                                 }
                                 continue loop0;
                              }
                           }
                        }
                        addr256:
                     }
                     this.addEventListener("creationComplete",this.___ProfessionalLevelUpMiniLayer_MiniLayerWindow1_creationComplete);
                     if(_loc4_)
                     {
                        §§goto(addr256);
                     }
                     §§goto(addr260);
                  }
                  addr126:
                  §§pop().§§slot[2] = [];
                  if(_loc4_ || _loc1_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr260);
                     }
                     §§goto(addr257);
                  }
                  if(_watcherSetupUtil == null)
                  {
                     if(!_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                        addr174:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc4_ || _loc3_)
                        {
                        }
                        §§goto(addr257);
                     }
                     addr166:
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr174);
                     }
                     §§goto(addr257);
                  }
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return ProfessionalLevelUpMiniLayer[param1];
                  },bindings,watchers);
                  if(_loc4_)
                  {
                     addr202:
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(_loc4_)
                     {
                        §§goto(addr219);
                     }
                  }
                  §§goto(addr241);
               }
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr126);
               }
               §§goto(addr241);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc2_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr202);
               }
               §§goto(addr219);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(_loc4_ || _loc1_)
            {
               super();
               if(!_loc3_)
               {
                  §§goto(addr90);
               }
               §§goto(addr166);
            }
            §§goto(addr219);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_ProfessionalLevelUpMiniLayerWatcherSetupUtil");
         if(_loc4_)
         {
            §§goto(addr166);
         }
         §§goto(addr104);
      }
      
      private static function getString(param1:String, param2:String, param3:Array = null) : String
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            if(param3 == null)
            {
            }
            §§goto(addr29);
         }
         param3 = [];
         addr29:
         §§push(StringUtil.substitute(ResourceManager.getInstance().getString(param1,param2),param3));
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         return §§pop();
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ProfessionalLevelUpMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr43);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.title = getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.title.capital");
         }
      }
      
      private function onDeclineClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(EVENT_DECLINE));
         }
      }
      
      private function onAcceptClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            dispatchEvent(new Event(EVENT_ACCEPT));
         }
      }
      
      public function set data(param1:ProfessionalLevelUpLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(_loc2_)
            {
            }
            §§goto(addr25);
         }
         this._dirty = true;
         if(_loc2_)
         {
            §§goto(addr25);
         }
         addr25:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:String = null;
         var _loc2_:* = null;
         if(_loc5_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc5_ || _loc3_)
            {
               §§push(this._dirty);
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§pop();
                           if(!(_loc4_ && Boolean(this)))
                           {
                              addr104:
                              §§push(this._data);
                              if(_loc5_)
                              {
                                 §§push(§§pop());
                              }
                              if(§§pop().gender)
                              {
                                 if(!_loc4_)
                                 {
                                    addr697:
                                    §§push("male");
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       addr125:
                                       _loc1_ = §§pop();
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§push(this._data);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             addr143:
                                             if(§§pop().possibleSpecialisations.length == 0)
                                             {
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   this._layerState = this.STATE_SKILLP;
                                                   if(!(_loc4_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(this.acceptButton);
                                                      if(_loc5_)
                                                      {
                                                         §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.button.skillpointsok.capital"));
                                                         if(_loc5_)
                                                         {
                                                            §§pop().label = §§pop();
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                               §§push(this.acceptButton);
                                                               if(_loc5_ || _loc3_)
                                                               {
                                                                  §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.btn.tooltip"));
                                                                  if(!_loc4_)
                                                                  {
                                                                     §§pop().toolTip = §§pop();
                                                                     addr517:
                                                                     if(!_loc4_)
                                                                     {
                                                                        addr639:
                                                                        §§push(this.declineButton);
                                                                        if(_loc5_)
                                                                        {
                                                                           §§push(this.declineButton);
                                                                           if(!_loc4_)
                                                                           {
                                                                              §§push(false);
                                                                              if(_loc5_ || Boolean(_loc1_))
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc5_ || Boolean(this))
                                                                                 {
                                                                                    var _loc3_:* = §§pop();
                                                                                    if(_loc5_ || Boolean(this))
                                                                                    {
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(!(_loc4_ && _loc3_))
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(_loc5_ || _loc3_)
                                                                                          {
                                                                                             if(_loc5_)
                                                                                             {
                                                                                                §§pop().visible = §§pop();
                                                                                                if(_loc5_ || Boolean(this))
                                                                                                {
                                                                                                   this.newSpecGroup.includeInLayout = _loc3_ = false;
                                                                                                   this.newSpecGroup.visible = _loc3_;
                                                                                                   if(_loc4_)
                                                                                                   {
                                                                                                      addr456:
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                addr416:
                                                                                                §§pop().visible = §§pop();
                                                                                                if(!(_loc4_ && _loc3_))
                                                                                                {
                                                                                                   §§push(this.specText);
                                                                                                   if(_loc5_ || _loc3_)
                                                                                                   {
                                                                                                      §§push(§§findproperty(getString));
                                                                                                      §§push("rcl.professions");
                                                                                                      §§push("rcl.professions.");
                                                                                                      if(!_loc4_)
                                                                                                      {
                                                                                                         §§push(§§pop() + this._data.possibleSpecialisations[0].gfxId);
                                                                                                      }
                                                                                                      §§push(§§pop().getString(§§pop(),§§pop()));
                                                                                                      if(!_loc4_)
                                                                                                      {
                                                                                                         §§pop().text = §§pop();
                                                                                                         if(!(_loc4_ && Boolean(_loc2_)))
                                                                                                         {
                                                                                                            §§goto(addr456);
                                                                                                         }
                                                                                                         addr707:
                                                                                                         §§push(this.layerText);
                                                                                                         §§push(§§findproperty(getString));
                                                                                                         §§push("rcl.miniLayer.prefessionallevelup");
                                                                                                         §§push("rcl.miniLayer.prefessionallevelup.");
                                                                                                         if(_loc5_)
                                                                                                         {
                                                                                                            addr740:
                                                                                                            §§push(this._layerState);
                                                                                                            if(_loc5_)
                                                                                                            {
                                                                                                               §§push(§§pop() + §§pop());
                                                                                                               if(_loc5_)
                                                                                                               {
                                                                                                                  §§push(§§pop() + ".text.");
                                                                                                                  if(_loc4_ && _loc3_)
                                                                                                                  {
                                                                                                                  }
                                                                                                                  addr739:
                                                                                                                  §§push(_loc2_);
                                                                                                               }
                                                                                                            }
                                                                                                            §§pop().text = §§pop().getString(§§pop(),§§pop(),null);
                                                                                                            if(_loc5_)
                                                                                                            {
                                                                                                               addr745:
                                                                                                               §§push(this.minilayerFlavor);
                                                                                                               §§push(§§findproperty(getString));
                                                                                                               §§push("rcl.miniLayer.prefessionallevelup");
                                                                                                               §§push("rcl.miniLayer.prefessionallevelup.");
                                                                                                               if(!(_loc4_ && Boolean(this)))
                                                                                                               {
                                                                                                                  §§push(this._layerState);
                                                                                                                  if(!_loc4_)
                                                                                                                  {
                                                                                                                     §§push(§§pop() + §§pop());
                                                                                                                     if(!(_loc4_ && Boolean(_loc1_)))
                                                                                                                     {
                                                                                                                        §§push(§§pop() + ".flavour.");
                                                                                                                        if(_loc4_ && _loc3_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                        addr787:
                                                                                                                        §§pop().text = §§pop().getString(§§pop(),§§pop(),[this._data.currentLevel]);
                                                                                                                     }
                                                                                                                  }
                                                                                                                  addr786:
                                                                                                                  §§goto(addr787);
                                                                                                                  §§push(§§pop() + §§pop());
                                                                                                               }
                                                                                                               §§goto(addr786);
                                                                                                               §§push(_loc1_);
                                                                                                            }
                                                                                                         }
                                                                                                         §§push(_loc1_);
                                                                                                         if(_loc5_ || Boolean(_loc1_))
                                                                                                         {
                                                                                                            §§goto(addr739);
                                                                                                            §§push(§§pop() + §§pop());
                                                                                                         }
                                                                                                         §§goto(addr740);
                                                                                                      }
                                                                                                      addr670:
                                                                                                      §§pop().text = §§pop();
                                                                                                      if(_loc5_ || Boolean(this))
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr707);
                                                                                                   }
                                                                                                   addr657:
                                                                                                   §§push(§§findproperty(getString));
                                                                                                   §§push("rcl.professions");
                                                                                                   §§push("rcl.professions.");
                                                                                                   if(!_loc4_)
                                                                                                   {
                                                                                                      §§push(§§pop() + this._data.possibleSpecialisations[0].gfxId);
                                                                                                   }
                                                                                                   §§goto(addr670);
                                                                                                   §§push(§§pop().getString(§§pop(),§§pop()));
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr502:
                                                                                                   §§push(this.acceptButton);
                                                                                                   if(!(_loc4_ && Boolean(this)))
                                                                                                   {
                                                                                                      addr529:
                                                                                                      §§push("confirm");
                                                                                                      if(!_loc4_)
                                                                                                      {
                                                                                                         §§pop().styleName = §§pop();
                                                                                                         if(_loc5_)
                                                                                                         {
                                                                                                         }
                                                                                                         addr637:
                                                                                                         §§push(this.declineButton);
                                                                                                      }
                                                                                                      §§pop().imageNameLeft = §§pop();
                                                                                                      if(_loc4_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                   addr521:
                                                                                                   §§push("icon_check");
                                                                                                   if(_loc5_ || _loc3_)
                                                                                                   {
                                                                                                      §§goto(addr529);
                                                                                                   }
                                                                                                   §§pop().libNameLeft = §§pop();
                                                                                                   if(_loc5_ || _loc3_)
                                                                                                   {
                                                                                                      addr543:
                                                                                                      §§push(this.declineButton);
                                                                                                      if(_loc5_ || Boolean(this))
                                                                                                      {
                                                                                                         §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.button.declinespec.capital"));
                                                                                                         if(!_loc4_)
                                                                                                         {
                                                                                                            §§pop().label = §§pop();
                                                                                                            if(_loc5_)
                                                                                                            {
                                                                                                               §§push(this.declineButton);
                                                                                                               if(_loc5_ || Boolean(this))
                                                                                                               {
                                                                                                               }
                                                                                                               addr617:
                                                                                                               §§pop().libNameLeft = "gui_popups_miniLayer";
                                                                                                               addr616:
                                                                                                               if(_loc5_ || Boolean(_loc1_))
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         addr574:
                                                                                                         §§pop().toolTip = §§pop();
                                                                                                         if(_loc4_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr574);
                                                                                                      §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.btn.deny.tooltip"));
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr793);
                                                                                          }
                                                                                          addr647:
                                                                                          §§pop().visible = §§pop();
                                                                                          if(_loc4_ && _loc3_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr707);
                                                                                          addr646:
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr385:
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(_loc5_ || _loc3_)
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(!(_loc4_ && Boolean(_loc1_)))
                                                                                          {
                                                                                             if(_loc5_ || Boolean(this))
                                                                                             {
                                                                                                §§goto(addr416);
                                                                                             }
                                                                                             §§goto(addr647);
                                                                                          }
                                                                                          §§goto(addr646);
                                                                                       }
                                                                                    }
                                                                                    addr645:
                                                                                    §§goto(addr647);
                                                                                    §§push(_loc3_);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr382:
                                                                                    _loc3_ = §§pop();
                                                                                    if(_loc5_)
                                                                                    {
                                                                                       §§goto(addr385);
                                                                                    }
                                                                                 }
                                                                                 addr644:
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 §§goto(addr645);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              addr366:
                                                                              §§push(false);
                                                                              if(!(_loc4_ && Boolean(this)))
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc5_ || Boolean(this))
                                                                                 {
                                                                                    §§goto(addr382);
                                                                                 }
                                                                                 addr643:
                                                                                 _loc3_ = §§pop();
                                                                                 §§goto(addr644);
                                                                              }
                                                                           }
                                                                           addr642:
                                                                           §§goto(addr643);
                                                                           §§push(§§pop());
                                                                        }
                                                                        §§goto(addr642);
                                                                        §§push(this.declineButton);
                                                                        §§push(true);
                                                                     }
                                                                     §§push(this.acceptButton);
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§goto(addr521);
                                                                     }
                                                                  }
                                                                  addr678:
                                                                  §§push("<FONT Face=\'Arial Black\' Size=\'14\' Color=\'#57605B\'> +");
                                                                  if(_loc4_ && _loc3_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr597:
                                                            §§push(this.declineButton);
                                                            if(!_loc4_)
                                                            {
                                                               addr601:
                                                               §§push("icon_cancel");
                                                               if(!_loc4_)
                                                               {
                                                                  §§pop().imageNameLeft = §§pop();
                                                                  if(_loc5_ || Boolean(_loc2_))
                                                                  {
                                                                     §§push(this.declineButton);
                                                                     if(_loc5_)
                                                                     {
                                                                        §§goto(addr616);
                                                                     }
                                                                  }
                                                                  §§goto(addr678);
                                                               }
                                                               §§goto(addr617);
                                                            }
                                                            §§goto(addr639);
                                                         }
                                                         addr311:
                                                         §§pop().label = §§pop();
                                                         if(_loc5_)
                                                         {
                                                            addr314:
                                                            §§push(this.acceptButton);
                                                            if(!_loc4_)
                                                            {
                                                               §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.btn.tooltip"));
                                                               if(!(_loc4_ && Boolean(_loc2_)))
                                                               {
                                                                  §§pop().toolTip = §§pop();
                                                                  if(_loc5_)
                                                                  {
                                                                  }
                                                                  §§goto(addr745);
                                                               }
                                                               §§goto(addr543);
                                                            }
                                                            §§goto(addr529);
                                                         }
                                                         §§goto(addr678);
                                                      }
                                                      addr534:
                                                      §§goto(addr521);
                                                      §§push("gui_popups_miniLayer");
                                                   }
                                                   else
                                                   {
                                                      addr296:
                                                      §§push(this.acceptButton);
                                                      if(!(_loc4_ && Boolean(_loc1_)))
                                                      {
                                                         §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.button.herook.capital"));
                                                         if(!_loc4_)
                                                         {
                                                            §§goto(addr311);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr495:
                                                         §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.btn.accept.tooltip"));
                                                      }
                                                   }
                                                   addr499:
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      §§goto(addr502);
                                                   }
                                                   §§goto(addr543);
                                                }
                                             }
                                             else
                                             {
                                                §§push(this._data);
                                             }
                                             addr532:
                                             §§goto(addr534);
                                             §§push(this.acceptButton);
                                          }
                                          if(§§pop().possibleSpecialisations[0].rank == ServerProfessionalConstants.HERO)
                                          {
                                             if(!_loc4_)
                                             {
                                                this._layerState = this.STATE_HERO;
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr296);
                                                }
                                             }
                                             §§goto(addr637);
                                          }
                                          else
                                          {
                                             this._layerState = this.STATE_SPEC;
                                             if(!(_loc4_ && Boolean(_loc2_)))
                                             {
                                                §§push(this.acceptButton);
                                                if(!_loc4_)
                                                {
                                                   §§push(getString("rcl.miniLayer.prefessionallevelup","rcl.miniLayer.prefessionallevelup.button.acceptspec.capital"));
                                                   if(_loc5_)
                                                   {
                                                      §§pop().label = §§pop();
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§push(this.acceptButton);
                                                         if(_loc5_ || Boolean(_loc1_))
                                                         {
                                                            §§goto(addr495);
                                                         }
                                                         §§goto(addr534);
                                                      }
                                                      §§goto(addr793);
                                                   }
                                                   §§goto(addr499);
                                                }
                                                §§goto(addr502);
                                             }
                                          }
                                          §§goto(addr532);
                                       }
                                       §§push(this.newSpec);
                                       if(!_loc4_)
                                       {
                                          §§push(this._data);
                                          if(_loc5_)
                                          {
                                             §§pop().dynaBmpSourceName = §§pop().possibleSpecialisations[0].gfxId.toString();
                                             if(!_loc4_)
                                             {
                                                §§push(this.declineButton);
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   §§push(this.declineButton);
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§goto(addr366);
                                                   }
                                                   §§goto(addr639);
                                                }
                                                addr586:
                                                §§push("abort");
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   §§pop().styleName = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§goto(addr597);
                                                   }
                                                   §§goto(addr637);
                                                }
                                                §§goto(addr617);
                                             }
                                             §§goto(addr517);
                                          }
                                          addr629:
                                          §§pop().dynaBmpSourceName = §§pop().possibleSpecialisations[0].gfxId.toString();
                                          if(!_loc4_)
                                          {
                                             §§goto(addr637);
                                          }
                                          §§goto(addr707);
                                       }
                                       §§goto(addr629);
                                       §§push(this._data);
                                    }
                                    _loc2_ = §§pop() + "</FONT>";
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§goto(addr707);
                                    }
                                    §§goto(addr745);
                                 }
                              }
                              else
                              {
                                 §§push("female");
                                 if(_loc5_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr125);
                                 }
                              }
                              §§push(§§pop() + this._data.skillPointGain);
                              if(_loc4_ && Boolean(_loc1_))
                              {
                              }
                              §§goto(addr697);
                           }
                           §§push(this.declineButton);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr586);
                           }
                           §§goto(addr601);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc5_ || Boolean(this))
                  {
                     this._dirty = false;
                     if(_loc5_ || Boolean(this))
                     {
                        this.professionalSlot.data = this._data;
                        if(_loc5_ || _loc3_)
                        {
                        }
                        §§goto(addr678);
                     }
                     §§goto(addr314);
                  }
                  §§push(this._data);
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§goto(addr104);
                  }
                  §§goto(addr143);
               }
               addr793:
               return;
            }
            §§goto(addr657);
            §§push(this.specText);
         }
         §§goto(addr125);
         §§push(this.newSpec);
      }
      
      private function _ProfessionalLevelUpMiniLayer_Array1_c() : Array
      {
         return [this._ProfessionalLevelUpMiniLayer_VGroup1_i(),this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib4_c()];
      }
      
      private function _ProfessionalLevelUpMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_)
                     {
                        _loc1_.paddingTop = -20;
                        if(_loc2_)
                        {
                           _loc1_.gap = -5;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr74);
                        }
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_HGroup1_c(),this._ProfessionalLevelUpMiniLayer_HGroup2_c(),this._ProfessionalLevelUpMiniLayer_Group4_c(),this._ProfessionalLevelUpMiniLayer_HGroup4_c()];
               if(!_loc3_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr101);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            addr101:
            this.mainGroup = _loc1_;
            if(!_loc3_)
            {
               addr74:
               _loc1_.id = "mainGroup";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr112);
                  }
               }
               BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
            }
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 40;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr98);
            }
            §§goto(addr90);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_LocaLabel1_i()];
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr95);
         }
         addr90:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr95:
               _loc1_.document = this;
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.id = "minilayerFlavor";
                     if(_loc3_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                        addr84:
                        this.minilayerFlavor = _loc1_;
                        if(_loc3_)
                        {
                           addr89:
                           BindingManager.executeBindings(this,"minilayerFlavor",this.minilayerFlavor);
                        }
                     }
                  }
                  return _loc1_;
               }
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         §§goto(addr89);
      }
      
      private function _ProfessionalLevelUpMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_Group1_c(),this._ProfessionalLevelUpMiniLayer_Group2_c()];
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_SpecialistSlotComponent1_i(),this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib1_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_SpecialistSlotComponent1_i() : SpecialistSlotComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpecialistSlotComponent = new SpecialistSlotComponent();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.id = "professionalSlot";
               if(_loc3_)
               {
               }
               addr69:
               BindingManager.executeBindings(this,"professionalSlot",this.professionalSlot);
               §§goto(addr75);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr75:
               return _loc1_;
            }
            §§goto(addr69);
         }
         this.professionalSlot = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr69);
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc2_)
               {
                  _loc1_.width = 80;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_Group3_c(),this._ProfessionalLevelUpMiniLayer_VGroup2_c()];
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr57);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr57);
            }
         }
         addr57:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib2_i(),this._ProfessionalLevelUpMiniLayer_BriskMCDynaLib1_c(),this._ProfessionalLevelUpMiniLayer_BriskMCDynaLib2_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.id = "_ProfessionalLevelUpMiniLayer_BriskImageDynaLib2";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib2 = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"_ProfessionalLevelUpMiniLayer_BriskImageDynaLib2",this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib2);
         addr79:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.dynaMCSourceName = "stickytape_left";
         if(!_loc2_)
         {
            _loc1_.width = 20;
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.height = 106;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.left = -4;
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
         addr82:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.width = 20;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.height = 106;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr97);
               }
               _loc1_.right = -2;
               if(_loc3_)
               {
               }
               §§goto(addr97);
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr94:
               _loc1_.document = this;
               §§goto(addr97);
            }
         }
         addr97:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.height = 140;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc3_)
                        {
                           _loc1_.paddingTop = 10;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr136);
               }
            }
            §§goto(addr119);
         }
         _loc1_.paddingBottom = 10;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 10;
            if(_loc3_)
            {
               _loc1_.paddingLeft = 10;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr133);
            }
            _loc1_.paddingRight = 10;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr119:
               _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_LocaLabel2_i(),this._ProfessionalLevelUpMiniLayer_HGroup3_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr133:
                        _loc1_.document = this;
                     }
                  }
               }
               §§goto(addr136);
            }
         }
         addr136:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc3_)
            {
               _loc1_.maxWidth = 300;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "layerText";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            addr78:
            this.layerText = _loc1_;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr88);
            }
            addr88:
            BindingManager.executeBindings(this,"layerText",this.layerText);
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _ProfessionalLevelUpMiniLayer_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_BriskImageDynaLib3_i(),this._ProfessionalLevelUpMiniLayer_LocaLabel3_i()];
            if(!_loc2_)
            {
               §§goto(addr51);
            }
            addr51:
            _loc1_.id = "newSpecGroup";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr61:
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr88:
                     BindingManager.executeBindings(this,"newSpecGroup",this.newSpecGroup);
                  }
               }
               this.newSpecGroup = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr88);
               }
            }
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "1100006";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "big_badges";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
            if(!_loc3_)
            {
               _loc1_.id = "newSpec";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr73);
         }
         BindingManager.executeBindings(this,"newSpec",this.newSpec);
         addr73:
         this.newSpec = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "profLevelUpSpec";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.text = "DEVText";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "specText";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr89);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"specText",this.specText);
         addr89:
         this.specText = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 13;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr39);
            }
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._ProfessionalLevelUpMiniLayer_MultistateButton1_i(),this._ProfessionalLevelUpMiniLayer_MultistateButton2_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr77);
            }
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProfessionalLevelUpMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.label = "DEVText";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr96);
         }
         _loc1_.width = 210;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.addEventListener("click",this.__acceptButton_click);
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.id = "acceptButton";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            addr85:
            this.acceptButton = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
            }
            §§goto(addr96);
         }
         addr96:
         return _loc1_;
      }
      
      public function __acceptButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.onAcceptClick();
         }
      }
      
      private function _ProfessionalLevelUpMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.label = "DEVText";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 210;
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__declineButton_click);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr63:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr90);
               }
               _loc1_.id = "declineButton";
               if(_loc2_)
               {
               }
               addr90:
               BindingManager.executeBindings(this,"declineButton",this.declineButton);
               return _loc1_;
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
         }
         this.declineButton = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         §§goto(addr63);
      }
      
      public function __declineButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onDeclineClick();
         }
      }
      
      private function _ProfessionalLevelUpMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_levelUp__large";
               if(!_loc3_)
               {
                  _loc1_.top = -60;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
            _loc1_.left = -18;
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      public function ___ProfessionalLevelUpMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.onCreationComplete(param1);
         }
      }
      
      private function _ProfessionalLevelUpMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ && Boolean(this))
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
            §§pop()[0] = new Binding(this,function():BriskDynaVo
            {
               return new BriskDynaVo("gui_popups_emergencyBook","quadrillen_levelup");
            },null,"_ProfessionalLevelUpMiniLayer_BriskImageDynaLib2.briskDynaVo");
            §§goto(addr68);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1480909402acceptButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1480909402acceptButton = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get declineButton() : MultistateButton
      {
         return this._1600068152declineButton;
      }
      
      public function set declineButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1600068152declineButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1600068152declineButton = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"declineButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerText() : LocaLabel
      {
         return this._1664451042layerText;
      }
      
      public function set layerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1664451042layerText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1664451042layerText = param1;
                  if(_loc4_ || _loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerText",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._273241018mainGroup = param1;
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get minilayerFlavor() : LocaLabel
      {
         return this._119892632minilayerFlavor;
      }
      
      public function set minilayerFlavor(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._119892632minilayerFlavor;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._119892632minilayerFlavor = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minilayerFlavor",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get newSpec() : BriskImageDynaLib
      {
         return this._1845183867newSpec;
      }
      
      public function set newSpec(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1845183867newSpec;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1845183867newSpec = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newSpec",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get newSpecGroup() : HGroup
      {
         return this._1421216316newSpecGroup;
      }
      
      public function set newSpecGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1421216316newSpecGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1421216316newSpecGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newSpecGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalSlot() : SpecialistSlotComponent
      {
         return this._1795780411professionalSlot;
      }
      
      public function set professionalSlot(param1:SpecialistSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1795780411professionalSlot;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1795780411professionalSlot = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalSlot",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get specText() : LocaLabel
      {
         return this._2133501048specText;
      }
      
      public function set specText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2133501048specText;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2133501048specText = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specText",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

