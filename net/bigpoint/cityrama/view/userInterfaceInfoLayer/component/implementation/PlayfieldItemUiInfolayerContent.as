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
   import mx.core.UIComponent;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryChallengeDTO;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerEnergyMoodComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerProductionComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerResidentialComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerShopComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.PlayfieldItemUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SpecificPlayfieldItemUiInfolayerContentVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class PlayfieldItemUiInfolayerContent extends AbstractUIInfolayerComponent implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      public var _PlayfieldItemUiInfolayerContent_Group2:Group;
      
      public var _PlayfieldItemUiInfolayerContent_Group3:Group;
      
      public var _PlayfieldItemUiInfolayerContent_Group4:Group;
      
      public var _PlayfieldItemUiInfolayerContent_LocaLabel4:LocaLabel;
      
      private var _282001022contentVGroup:VGroup;
      
      private var _284027091firebadge:BriskImageDynaLib;
      
      private var _1454149207hospitalbadge:BriskImageDynaLib;
      
      private var _96419224masteryGroup:VGroup;
      
      private var _350687281masteryProgressBar:SlimProgressBarComponent;
      
      private var _85291001masteryStar0:BriskImageDynaLib;
      
      private var _85291000masteryStar1:BriskImageDynaLib;
      
      private var _85290999masteryStar2:BriskImageDynaLib;
      
      private var _85290998masteryStar3:BriskImageDynaLib;
      
      private var _85290997masteryStar4:BriskImageDynaLib;
      
      private var _1694421686masteryStarGroup:HGroup;
      
      private var _845656926moodEnergyComponent:InfoLayerEnergyMoodComponent;
      
      private var _407317255permissionAmount:LocaLabel;
      
      private var _1643738640permissionGroup:VGroup;
      
      private var _1438451992permissionIcon:BriskImageDynaLib;
      
      private var _1639640475permissionLabel:LocaLabel;
      
      private var _1595242821policebadge:BriskImageDynaLib;
      
      private var _366670780productionComponent:InfoLayerProductionComponent;
      
      private var _607607385residentialComponent:InfoLayerResidentialComponent;
      
      private var _726395105securityGroup:VGroup;
      
      private var _665626969shopComponent:InfoLayerShopComponent;
      
      private var _1286778554specialGroup:VGroup;
      
      private var _1615133998specialtextLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:PlayfieldItemUiInfolayerContentVo;
      
      private var _masteryStars:Vector.<BriskImageDynaLib>;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function PlayfieldItemUiInfolayerContent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr142:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_PlayfieldItemUiInfolayerContentWatcherSetupUtil");
                  if(!_loc3_)
                  {
                     addr156:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        addr159:
                        §§pop().§§slot[5]["init"](null);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           addr176:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return PlayfieldItemUiInfolayerContent[param1];
                           },bindings,watchers);
                           if(_loc4_ || _loc2_)
                           {
                           }
                           addr251:
                           this.mxmlContentFactory = new DeferredInstanceFromFunction(this._PlayfieldItemUiInfolayerContent_Array1_c);
                           addr263:
                           if(!_loc3_)
                           {
                              addr259:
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
                                          if(!_loc4_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc3_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(_loc3_)
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(!(_loc3_ && Boolean(this)))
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
                        }
                        addr226:
                        this.maxWidth = 230;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           this.width = 230;
                           if(_loc4_ || _loc3_)
                           {
                              addr246:
                              this.minWidth = 230;
                              if(_loc3_)
                              {
                              }
                              §§goto(addr259);
                           }
                           §§goto(addr263);
                        }
                        §§goto(addr251);
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr251);
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc4_)
                  {
                     addr209:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!_loc3_)
                     {
                        §§goto(addr226);
                     }
                     §§goto(addr251);
                  }
                  §§goto(addr246);
               }
               addr71:
               super();
               if(_loc4_ || _loc1_)
               {
                  mx_internal::_document = this;
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().§§slot[1] = this._PlayfieldItemUiInfolayerContent_bindingsSetup();
                        if(!(_loc3_ && _loc2_))
                        {
                           addr108:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           §§pop().§§slot[3] = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr176);
                        }
                        addr129:
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr246);
                        }
                        §§goto(addr176);
                     }
                  }
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr142);
                  }
                  §§goto(addr159);
               }
               §§goto(addr176);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || Boolean(this))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr71);
                        }
                        §§goto(addr129);
                     }
                     §§goto(addr156);
                  }
                  §§goto(addr209);
               }
               §§goto(addr176);
            }
            §§goto(addr108);
         }
         §§pop().§§slot[2] = [];
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§goto(addr108);
            }
            §§goto(addr142);
         }
         §§goto(addr209);
      }
      
      private static function getColorFromAmount(param1:Number) : uint
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(param1);
            if(!_loc2_)
            {
               §§push(0);
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr75);
               }
               addr62:
               if(§§pop() > §§pop())
               {
                  if(!_loc2_)
                  {
                     §§goto(addr65);
                  }
                  §§goto(addr75);
               }
               addr75:
               if(§§pop() < §§pop())
               {
                  if(_loc2_)
                  {
                     addr65:
                     §§push(8237580);
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
               else
               {
                  §§push(param1);
               }
               return §§pop();
               §§push(7303023);
            }
            §§goto(addr62);
            §§push(0);
         }
         §§push(14300688);
         if(_loc3_ || _loc3_)
         {
            return §§pop();
         }
         addr73:
         return §§pop();
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            PlayfieldItemUiInfolayerContent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!(param1 is PlayfieldItemUiInfolayerContentVo))
            {
               throw new ArgumentError("Wrong Vo for this component use PlayfieldItemUiInfolayerContentVo " + this);
            }
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr41);
         }
         this._implementationData = param1 as PlayfieldItemUiInfolayerContentVo;
         if(_loc3_)
         {
            §§goto(addr41);
         }
         addr41:
         super.data = param1;
         if(_loc3_)
         {
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc1_)
         {
            §§push(Boolean(this._implementationData));
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     addr64:
                     if(_loc2_ || _loc3_)
                     {
                        §§push(_dirty);
                     }
                     this.checkBuildingMastery();
                     if(_loc2_)
                     {
                        §§push(this.moodEnergyComponent);
                        if(_loc2_)
                        {
                           §§pop().data = this._implementationData.infoLayerConfigPlayfieldItemVo;
                           if(!(_loc3_ && _loc1_))
                           {
                              §§push(this.moodEnergyComponent);
                           }
                        }
                        §§push(this.moodEnergyComponent);
                        if(_loc2_ || _loc3_)
                        {
                           §§push(!isNaN(this._implementationData.infoLayerConfigPlayfieldItemVo.energyValue));
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(§§pop());
                              if(!_loc3_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 addr122:
                                 §§push(§§pop());
                              }
                              var _loc1_:* = §§pop();
                              §§pop().visible = §§pop();
                              §§pop().includeInLayout = _loc1_;
                              if(_loc2_)
                              {
                                 §§push(this.residentialComponent);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§pop().data = this._implementationData.infoLayerConfigPlayfieldItemVo;
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                    addr217:
                                    §§push(this.shopComponent);
                                    if(_loc2_)
                                    {
                                       §§pop().data = this._implementationData.infoLayerConfigPlayfieldItemVo;
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr276);
                                    }
                                    addr229:
                                    §§push(this.shopComponent);
                                    §§push(this._implementationData.infoLayerConfigPlayfieldItemVo.shopRadius == null);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(!§§pop());
                                    }
                                    §§pop().includeInLayout = §§pop().visible = §§pop();
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr274);
                                 }
                                 addr159:
                                 §§push(this.residentialComponent);
                                 §§push(this._implementationData.infoLayerConfigPlayfieldItemVo.baseharvestOutput == null);
                                 if(_loc2_)
                                 {
                                    §§push(!§§pop());
                                 }
                                 §§pop().includeInLayout = §§pop().visible = §§pop();
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    addr183:
                                    §§push(this.productionComponent);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§pop().data = this._implementationData.infoLayerConfigPlayfieldItemVo;
                                       if(!_loc3_)
                                       {
                                          §§push(this.productionComponent);
                                       }
                                       addr274:
                                       super.commitProperties();
                                       §§goto(addr276);
                                    }
                                    §§pop().includeInLayout = this.productionComponent.visible = this._implementationData.infoLayerConfigPlayfieldItemVo.goodsProduced.length > 0;
                                    if(!_loc3_)
                                    {
                                       §§goto(addr217);
                                    }
                                    §§goto(addr276);
                                 }
                              }
                              this.setDividerVisibility();
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr217);
                              }
                              §§goto(addr276);
                           }
                           §§pop();
                        }
                        §§goto(addr122);
                        §§push(!isNaN(this._implementationData.infoLayerConfigPlayfieldItemVo.moodValue));
                     }
                     §§goto(addr159);
                     §§push(this.residentialComponent);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  this.checkSpecialStats();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.checkSecurityStats();
                     if(_loc2_)
                     {
                        this.checkPermissionAndLevelLockStats();
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr64);
                  }
                  addr276:
                  return;
               }
               §§goto(addr183);
            }
            §§goto(addr217);
         }
         §§goto(addr229);
         §§push(this.shopComponent);
      }
      
      private function checkBuildingMastery() : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc1_:MasteryChallengeDTO = null;
         var _loc2_:ConfigMasteryChallengeDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:BriskImageDynaLib = null;
         if(!_loc10_)
         {
            this.masteryGroup.visible = this.masteryGroup.includeInLayout = this._implementationData.masteryChallenge != null && Boolean(this._implementationData.configMasteryChallenge);
            if(!_loc10_)
            {
               if(!this.masteryGroup.visible)
               {
               }
               §§goto(addr218);
            }
         }
         _loc1_ = this._implementationData.masteryChallenge;
         _loc2_ = this._implementationData.configMasteryChallenge;
         if(_loc9_ || Boolean(_loc1_))
         {
            _loc3_ = 0;
         }
         while(true)
         {
            if(_loc2_ == null)
            {
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  addr111:
                  §§push(_loc3_);
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop());
                     if(_loc9_)
                     {
                        _loc4_ = §§pop();
                        if(_loc9_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr218);
                     }
                     §§goto(addr154);
                  }
                  _loc5_ = §§pop();
                  if(_loc9_ || Boolean(_loc3_))
                  {
                     addr153:
                     addr154:
                     var _loc7_:* = §§pop();
                     if(!(_loc10_ && Boolean(_loc1_)))
                     {
                        for each(_loc6_ in this.masteryStars)
                        {
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              if(_loc5_ < _loc4_)
                              {
                                 if(!_loc9_)
                                 {
                                    continue;
                                 }
                                 _loc6_.dynaBmpSourceName = "mastery_star_blue";
                                 if(!(_loc9_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                              }
                              else
                              {
                                 _loc6_.dynaBmpSourceName = "mastery_star_grey";
                                 if(_loc10_ && Boolean(_loc3_))
                                 {
                                    continue;
                                 }
                              }
                              _loc5_++;
                           }
                        }
                     }
                     addr218:
                     return;
                     §§push(0);
                  }
                  §§goto(addr218);
               }
            }
            else
            {
               if(_loc1_.config != _loc2_)
               {
                  _loc3_++;
                  if(_loc10_)
                  {
                     break;
                  }
                  _loc2_ = _loc2_.nextChallenge;
                  continue;
               }
               if(_loc9_)
               {
                  §§goto(addr111);
               }
            }
            this.masteryProgressBar.progress = _loc1_.currentProgress;
            if(_loc9_ || Boolean(_loc2_))
            {
               break;
            }
            §§goto(addr153);
         }
         §§push(0);
         if(!_loc10_)
         {
            §§goto(addr111);
         }
         §§goto(addr154);
      }
      
      private function get masteryStars() : Vector.<BriskImageDynaLib>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._masteryStars == null)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr68);
         }
         this._masteryStars = new <BriskImageDynaLib>[this.masteryStar0,this.masteryStar1,this.masteryStar2,this.masteryStar3,this.masteryStar4];
         addr68:
         return this._masteryStars;
      }
      
      private function checkSecurityStats() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:ConfigSecurityGradeDTO = null;
         if(!_loc5_)
         {
            this.securityGroup.visible = this.securityGroup.includeInLayout = this._implementationData.configSecurityGrades.length > 0;
            if(_loc6_)
            {
               this.firebadge.visible = this.firebadge.includeInLayout = false;
               if(_loc5_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr73);
         }
         this.policebadge.visible = this.policebadge.includeInLayout = false;
         if(!(_loc5_ && Boolean(this)))
         {
            addr73:
            this.hospitalbadge.visible = this.hospitalbadge.includeInLayout = false;
            §§goto(addr84);
         }
         addr84:
         var _loc2_:int = 0;
         for each(_loc1_ in this._implementationData.configSecurityGrades)
         {
            if(_loc6_ || Boolean(_loc2_))
            {
               var _loc4_:* = _loc1_.type;
               if(!_loc5_)
               {
                  §§push(ServerTagConstants.FIRE_DEPARTMENT);
                  if(_loc6_)
                  {
                     §§push(_loc4_);
                     if(_loc6_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc6_)
                           {
                              §§push(0);
                              if(_loc6_)
                              {
                              }
                           }
                           else
                           {
                              addr206:
                              §§push(1);
                              if(_loc5_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.POLICE_DEPARTMENT);
                           if(_loc6_ || Boolean(_loc2_))
                           {
                              §§push(_loc4_);
                              if(_loc6_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc5_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr206);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.HOSPITAL);
                                 }
                              }
                           }
                        }
                        addr222:
                        switch(§§pop())
                        {
                           case 0:
                              this.firebadge.visible = this.firebadge.includeInLayout = true;
                              if(_loc6_)
                              {
                              }
                              break;
                           case 1:
                              this.policebadge.visible = this.policebadge.includeInLayout = true;
                              if(_loc6_)
                              {
                              }
                              break;
                           case 2:
                              this.hospitalbadge.visible = this.hospitalbadge.includeInLayout = true;
                              if(_loc5_)
                              {
                              }
                              break;
                        }
                     }
                     addr213:
                     if(§§pop() !== §§pop())
                     {
                        §§push(3);
                     }
                     §§goto(addr222);
                  }
                  §§goto(addr213);
                  §§push(_loc4_);
               }
               §§push(2);
               if(_loc5_)
               {
               }
               §§goto(addr222);
            }
         }
      }
      
      private function checkPermissionAndLevelLockStats() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            var _loc1_:Boolean;
            topInformation.includeInLayout = _loc1_ = false;
            topInformation.visible = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               headerIcon.dynaBmpSourceName = "infolayer_icon_info";
               if(_loc3_)
               {
                  header.labelSidePaddings = 0;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._implementationData);
                     if(_loc3_ || _loc1_)
                     {
                        §§push(§§pop().userPermissionStock);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(0);
                           if(!_loc2_)
                           {
                              §§push(§§pop() > §§pop());
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(§§pop());
                                 if(!_loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§pop();
                                          addr576:
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§push(this._implementationData);
                                             if(_loc2_ && _loc2_)
                                             {
                                             }
                                             addr164:
                                             §§push(§§pop().isPremium);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      addr180:
                                                      §§push(this.permissionIcon);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push("permission_icon_constructed");
                                                         if(!_loc2_)
                                                         {
                                                            §§pop().dynaBmpSourceName = §§pop();
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            §§goto(addr678);
                                                         }
                                                      }
                                                      addr217:
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         addr226:
                                                         this.permissionLabel.text = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.permissions.label");
                                                         addr222:
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            addr420:
                                                            §§push(this._implementationData);
                                                            if(_loc3_)
                                                            {
                                                               §§push(§§pop().isReward);
                                                               if(_loc2_ && _loc3_)
                                                               {
                                                               }
                                                               addr580:
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc2_ && Boolean(this)))
                                                                  {
                                                                     addr588:
                                                                     _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_ALERT;
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                  }
                                                                  topInformation.text = LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.preHeader.harvest");
                                                                  if(_loc3_ || _loc3_)
                                                                  {
                                                                     addr607:
                                                                     topInformation.visible = topInformation.includeInLayout = true;
                                                                     if(_loc3_ || Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr623);
                                                            }
                                                            addr480:
                                                            addr482:
                                                            addr481:
                                                            if(§§pop().buyablePermissionStock > 0)
                                                            {
                                                               if(!(_loc2_ && _loc3_))
                                                               {
                                                                  _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_ALERT;
                                                                  if(_loc3_)
                                                                  {
                                                                     addr496:
                                                                     topInformation.visible = topInformation.includeInLayout = true;
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     addr515:
                                                                  }
                                                                  topInformation.text = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.permissions.rebuyable");
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr515);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr539:
                                                                     topInformation.visible = topInformation.includeInLayout = true;
                                                                     if(_loc2_ && Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr567:
                                                                  addr623:
                                                                  if(_data.headerIconDynaVo != null)
                                                                  {
                                                                     if(_loc3_ || _loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     headerIcon.visible = headerIcon.includeInLayout = false;
                                                                  }
                                                                  §§goto(addr678);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr588);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_GREY_X;
                                                               if(_loc2_)
                                                               {
                                                                  addr529:
                                                                  header.labelSidePaddings = 20;
                                                                  if(!(_loc2_ && _loc2_))
                                                                  {
                                                                     §§goto(addr539);
                                                                  }
                                                               }
                                                               headerIcon.visible = headerIcon.includeInLayout = true;
                                                               §§goto(addr645);
                                                            }
                                                            §§goto(addr567);
                                                            addr234:
                                                         }
                                                         else
                                                         {
                                                            addr350:
                                                            topInformation.includeInLayout = _loc1_ = true;
                                                            topInformation.visible = _loc1_;
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               topInformation.text = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.permissions.rebuyable");
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  addr379:
                                                                  _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_ALERT;
                                                                  if(!(_loc2_ && _loc2_))
                                                                  {
                                                                     addr390:
                                                                     §§goto(addr420);
                                                                  }
                                                                  §§goto(addr567);
                                                               }
                                                               §§goto(addr420);
                                                            }
                                                         }
                                                         topInformation.text = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.levellock",[this._implementationData.unlockLevel]);
                                                         if(!_loc2_)
                                                         {
                                                            §§goto(addr567);
                                                         }
                                                         addr645:
                                                         if(_loc2_ && _loc3_)
                                                         {
                                                         }
                                                         §§goto(addr678);
                                                      }
                                                   }
                                                   addr668:
                                                   §§goto(addr678);
                                                }
                                                else
                                                {
                                                   §§push(this.permissionIcon);
                                                }
                                                §§goto(addr217);
                                                §§push("permission_icon");
                                             }
                                          }
                                          §§goto(addr580);
                                          §§push((_data as SpecificPlayfieldItemUiInfolayerContentVo).isHarvestReady);
                                       }
                                       if(!§§pop())
                                       {
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§push(this._implementationData);
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                addr449:
                                                §§push(§§pop().isUnlocked);
                                                if(!_loc2_)
                                                {
                                                   addr452:
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_ || _loc3_)
                                                      {
                                                         addr460:
                                                         §§push(this._implementationData);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr480);
                                                      }
                                                      §§goto(addr588);
                                                   }
                                                   else
                                                   {
                                                      _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_LOCKED;
                                                      if(!_loc2_)
                                                      {
                                                         §§goto(addr529);
                                                      }
                                                   }
                                                   §§goto(addr539);
                                                }
                                                else
                                                {
                                                   addr573:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr580);
                                             }
                                             addr464:
                                             §§push(§§pop().userPermissionStock);
                                             if(_loc3_)
                                             {
                                                addr467:
                                                §§push(0);
                                                if(_loc3_ || _loc1_)
                                                {
                                                   addr475:
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      §§goto(addr645);
                                                   }
                                                   §§goto(addr420);
                                                }
                                                §§goto(addr482);
                                             }
                                             §§goto(addr481);
                                          }
                                          §§goto(addr576);
                                       }
                                       else
                                       {
                                          §§push(_data is SpecificPlayfieldItemUiInfolayerContentVo);
                                          if(!_loc2_)
                                          {
                                             §§goto(addr573);
                                          }
                                       }
                                       §§goto(addr580);
                                    }
                                 }
                                 addr283:
                                 if(§§pop())
                                 {
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§pop();
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§push(this._implementationData);
                                          if(_loc3_)
                                          {
                                             addr303:
                                             §§push(§§pop().userPermissionStock);
                                             if(_loc2_ && _loc3_)
                                             {
                                             }
                                             §§goto(addr467);
                                          }
                                          §§goto(addr449);
                                       }
                                       §§goto(addr390);
                                    }
                                    §§goto(addr580);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc2_ && _loc1_)
                                    {
                                    }
                                    §§goto(addr496);
                                 }
                                 else
                                 {
                                    _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_INFO;
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       this.permissionGroup.includeInLayout = _loc1_ = false;
                                       this.permissionGroup.visible = _loc1_;
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§goto(addr420);
                                       }
                                       §§goto(addr539);
                                    }
                                 }
                                 §§goto(addr496);
                              }
                              addr114:
                              if(§§pop())
                              {
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    this.permissionGroup.includeInLayout = _loc1_ = true;
                                    this.permissionGroup.visible = _loc1_;
                                    if(_loc3_)
                                    {
                                       this.permissionAmount.text = this._implementationData.userPermissionStock.toString();
                                       if(!_loc2_)
                                       {
                                          _data.headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_INFO;
                                          if(_loc3_ || _loc2_)
                                          {
                                             §§push(this._implementationData);
                                             if(_loc3_ || _loc3_)
                                             {
                                                §§goto(addr164);
                                             }
                                             else
                                             {
                                                §§goto(addr303);
                                             }
                                          }
                                          §§goto(addr180);
                                       }
                                       §§goto(addr607);
                                    }
                                    §§goto(addr379);
                                 }
                                 §§goto(addr460);
                              }
                              else
                              {
                                 §§push(this._implementationData);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop().needsPermissions);
                                    if(_loc3_)
                                    {
                                       addr242:
                                       §§push(§§pop());
                                       if(!_loc2_)
                                       {
                                          addr245:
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
                                                      §§push(this._implementationData);
                                                      if(_loc3_)
                                                      {
                                                         §§push(§§pop().buyablePermissionStock);
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§push(0);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            §§goto(addr475);
                                                         }
                                                         §§goto(addr467);
                                                      }
                                                      §§goto(addr464);
                                                   }
                                                   §§goto(addr350);
                                                }
                                             }
                                             addr282:
                                             §§push(§§pop());
                                          }
                                          §§goto(addr283);
                                       }
                                       §§goto(addr452);
                                    }
                                    §§goto(addr283);
                                 }
                              }
                              §§goto(addr449);
                           }
                           §§push(§§pop() > §§pop());
                           if(_loc3_ || _loc1_)
                           {
                              §§goto(addr282);
                           }
                           §§goto(addr573);
                        }
                        §§push(0);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(§§pop() <= §§pop());
                           if(!_loc2_)
                           {
                              §§goto(addr283);
                           }
                           §§goto(addr580);
                        }
                        §§goto(addr420);
                     }
                     §§push(§§pop().needsPermissions);
                     if(!_loc2_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           §§goto(addr114);
                        }
                        §§goto(addr245);
                     }
                     §§goto(addr242);
                  }
                  §§goto(addr420);
                  §§push(this._implementationData);
               }
               headerIcon.briskDynaVo = _data.headerIconDynaVo;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr645);
               }
               §§goto(addr678);
            }
            §§push(this.permissionLabel);
            if(!_loc2_)
            {
               §§push(LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.constructedAvailable"));
               if(!(_loc2_ && _loc1_))
               {
                  §§pop().text = §§pop();
                  if(_loc3_)
                  {
                  }
                  addr678:
                  return;
               }
               §§goto(addr234);
            }
            else
            {
               §§goto(addr222);
            }
         }
         this.permissionGroup.visible = this.permissionGroup.includeInLayout = false;
         if(!_loc2_)
         {
            §§goto(addr350);
         }
         §§goto(addr668);
      }
      
      private function checkSpecialStats() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.specialGroup.visible = this.specialGroup.includeInLayout = this._implementationData.specialText != null;
            if(_loc3_ || _loc3_)
            {
               this.specialtextLabel.text = this._implementationData.specialText;
            }
         }
      }
      
      private function setDividerVisibility() : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         var _loc4_:UIComponent = null;
         var _loc2_:Vector.<UIComponent> = new Vector.<UIComponent>();
         var _loc3_:int = 0;
         while(true)
         {
            §§push(_loc3_);
            if(_loc9_ || Boolean(this))
            {
               if(§§pop() >= this.contentVGroup.numElements)
               {
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     addr173:
                     break;
                  }
               }
               else
               {
                  §§push(Boolean(this.contentVGroup.getElementAt(_loc3_).includeInLayout));
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop());
                     if(_loc9_)
                     {
                        addr88:
                        if(!§§pop())
                        {
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              §§pop();
                              if(!_loc9_)
                              {
                                 continue;
                              }
                              §§push(this.contentVGroup.getElementAt(_loc3_) is BriskImageDynaLib);
                              if(_loc9_)
                              {
                              }
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(!_loc8_)
                           {
                              addr97:
                              if(this.contentVGroup.getElementAt(_loc3_) is BriskImageDynaLib)
                              {
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                              addr126:
                              _loc2_.push(this.contentVGroup.getElementAt(_loc3_));
                              if(_loc8_ && Boolean(_loc3_))
                              {
                              }
                           }
                           this.contentVGroup.getElementAt(_loc3_).includeInLayout = false;
                           if(_loc9_ || Boolean(this))
                           {
                              this.contentVGroup.getElementAt(_loc3_).visible = false;
                              if(!_loc8_)
                              {
                                 §§goto(addr126);
                              }
                           }
                        }
                        _loc3_++;
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           continue;
                        }
                        §§goto(addr173);
                     }
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                        }
                     }
                     §§goto(addr88);
                  }
                  §§pop();
                  if(_loc9_)
                  {
                     §§push(BriskImageDynaLib(this.contentVGroup.getElementAt(_loc3_)).dynaBmpSourceName == "infolayer_divider_new");
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§goto(addr88);
                     }
                     §§goto(addr97);
                  }
               }
               §§goto(addr297);
            }
            break;
         }
         var _loc5_:* = §§pop();
         if(!_loc8_)
         {
            for each(_loc4_ in _loc2_)
            {
               if(!(_loc4_ is BriskImageDynaLib))
               {
                  continue;
               }
               _loc1_ = _loc4_ as BriskImageDynaLib;
               if(!_loc8_)
               {
                  if(_loc1_.dynaBmpSourceName != "infolayer_divider_new")
                  {
                     continue;
                  }
                  if(_loc9_)
                  {
                     §§push(_loc2_.indexOf(_loc1_) == 0);
                     if(_loc9_ || Boolean(this))
                     {
                        §§push(!§§pop());
                        if(_loc9_)
                        {
                           if(§§pop())
                           {
                              if(_loc9_)
                              {
                                 §§pop();
                                 if(_loc8_ && Boolean(_loc3_))
                                 {
                                    continue;
                                 }
                              }
                           }
                           addr253:
                           if(!§§pop())
                           {
                              continue;
                           }
                           if(_loc8_ && Boolean(_loc2_))
                           {
                              continue;
                           }
                           §§push(_loc2_[_loc2_.indexOf(_loc1_) - 1] is BriskImageDynaLib);
                        }
                        addr245:
                        §§push(!§§pop());
                        if(_loc9_ || Boolean(_loc1_))
                        {
                           §§goto(addr253);
                        }
                     }
                     addr276:
                     if(!§§pop())
                     {
                        if(_loc9_ || Boolean(_loc1_))
                        {
                           _loc1_.includeInLayout = _loc1_.visible = true;
                        }
                     }
                     continue;
                  }
               }
               §§push(_loc2_.indexOf(_loc1_) == _loc2_.length - 1);
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  §§goto(addr245);
               }
               §§goto(addr276);
            }
         }
         addr297:
      }
      
      private function _PlayfieldItemUiInfolayerContent_Array1_c() : Array
      {
         return [this._PlayfieldItemUiInfolayerContent_VGroup1_i()];
      }
      
      private function _PlayfieldItemUiInfolayerContent_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.maxWidth = 220;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.paddingLeft = 5;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr115);
                  }
                  addr54:
                  _loc1_.minWidth = 1;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr115);
               }
               _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_VGroup2_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib2_c(),this._PlayfieldItemUiInfolayerContent_VGroup3_i(),this._PlayfieldItemUiInfolayerContent_VGroup4_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib8_c(),this._PlayfieldItemUiInfolayerContent_InfoLayerResidentialComponent1_i(),this._PlayfieldItemUiInfolayerContent_InfoLayerProductionComponent1_i(),this._PlayfieldItemUiInfolayerContent_InfoLayerShopComponent1_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib9_c(),this._PlayfieldItemUiInfolayerContent_VGroup5_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib13_c(),this._PlayfieldItemUiInfolayerContent_InfoLayerEnergyMoodComponent1_i()];
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "contentVGroup";
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr115);
                  }
               }
               addr115:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr147);
               }
               this.contentVGroup = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr147);
            }
         }
         _loc1_.paddingRight = 5;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr54);
         }
         addr147:
         BindingManager.executeBindings(this,"contentVGroup",this.contentVGroup);
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && _loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_HGroup1_c()];
            if(!_loc3_)
            {
               _loc1_.id = "permissionGroup";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr96);
                  }
               }
            }
            §§goto(addr90);
         }
         this.permissionGroup = _loc1_;
         if(_loc2_)
         {
            addr90:
            BindingManager.executeBindings(this,"permissionGroup",this.permissionGroup);
            §§goto(addr96);
         }
         addr96:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_LocaLabel1_i(),this._PlayfieldItemUiInfolayerContent_LocaLabel2_i(),this._PlayfieldItemUiInfolayerContent_Group1_c()];
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_ || _loc2_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.id = "permissionLabel";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                        addr79:
                        this.permissionLabel = _loc1_;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"permissionLabel",this.permissionLabel);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _PlayfieldItemUiInfolayerContent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "infoLabel";
               if(_loc2_ && _loc3_)
               {
               }
               addr69:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr74:
                  this.permissionAmount = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         _loc1_.id = "permissionAmount";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr69);
               }
               addr84:
               BindingManager.executeBindings(this,"permissionAmount",this.permissionAmount);
               addr90:
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _PlayfieldItemUiInfolayerContent_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 28;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 36;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib1_i()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr79:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc3_))
                  {
                     addr89:
                     this.permissionIcon = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"permissionIcon",this.permissionIcon);
               }
            }
            _loc1_.id = "permissionIcon";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr79);
                  }
               }
            }
            §§goto(addr89);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_infield_gui_infolayer";
                  if(_loc3_)
                  {
                  }
                  addr68:
                  _loc1_.document = this;
               }
            }
            _loc1_.dynaBmpSourceName = "infolayer_divider_new";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_LocaLabel3_i()];
            if(_loc2_)
            {
            }
            §§goto(addr96);
         }
         _loc1_.id = "specialGroup";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr80:
            this.specialGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr90:
               BindingManager.executeBindings(this,"specialGroup",this.specialGroup);
               §§goto(addr96);
            }
            addr96:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _PlayfieldItemUiInfolayerContent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "infoLabel";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 80;
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "specialtextLabel";
                     if(!(_loc2_ && _loc3_))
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
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
            }
            this.specialtextLabel = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"specialtextLabel",this.specialtextLabel);
         addr95:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            addr52:
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_HGroup2_i(),this._PlayfieldItemUiInfolayerContent_SlimProgressBarComponent1_i()];
            if(!_loc2_)
            {
               _loc1_.id = "masteryGroup";
               if(_loc2_)
               {
               }
               addr88:
               this.masteryGroup = _loc1_;
               if(_loc3_ || Boolean(this))
               {
                  addr98:
                  BindingManager.executeBindings(this,"masteryGroup",this.masteryGroup);
               }
               §§goto(addr104);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr98);
               }
               addr104:
               return _loc1_;
            }
            §§goto(addr88);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr52);
         }
         §§goto(addr88);
      }
      
      private function _PlayfieldItemUiInfolayerContent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib3_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib4_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib5_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib6_i(),this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib7_i()];
            if(_loc3_)
            {
               _loc1_.id = "masteryStarGroup";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            addr84:
            this.masteryStarGroup = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr94);
         }
         addr94:
         BindingManager.executeBindings(this,"masteryStarGroup",this.masteryStarGroup);
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.id = "masteryStar0";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        addr73:
                        BindingManager.executeBindings(this,"masteryStar0",this.masteryStar0);
                     }
                  }
                  this.masteryStar0 = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.id = "masteryStar1";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr75);
                  }
               }
            }
         }
         this.masteryStar1 = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            BindingManager.executeBindings(this,"masteryStar1",this.masteryStar1);
         }
         addr75:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.id = "masteryStar2";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            this.masteryStar2 = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"masteryStar2",this.masteryStar2);
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.id = "masteryStar3";
               if(_loc2_)
               {
               }
            }
            addr64:
            this.masteryStar3 = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"masteryStar3",this.masteryStar3);
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
               addr75:
               return _loc1_;
            }
         }
         §§goto(addr64);
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.id = "masteryStar4";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr79);
            }
            addr68:
            this.masteryStar4 = _loc1_;
            if(_loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"masteryStar4",this.masteryStar4);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr79:
               return _loc1_;
            }
            §§goto(addr73);
         }
         §§goto(addr68);
      }
      
      private function _PlayfieldItemUiInfolayerContent_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 155;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.progress = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr66);
         }
         _loc1_.id = "masteryProgressBar";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr66);
               }
            }
            §§goto(addr83);
         }
         addr66:
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr83:
            this.masteryProgressBar = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"masteryProgressBar",this.masteryProgressBar);
         addr99:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.visible = false;
               if(_loc3_)
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.dynaLibName = "gui_infield_gui_infolayer";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "infolayer_divider_new";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr78);
         }
         §§goto(addr68);
      }
      
      private function _PlayfieldItemUiInfolayerContent_InfoLayerResidentialComponent1_i() : InfoLayerResidentialComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerResidentialComponent = new InfoLayerResidentialComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "residentialComponent";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr69);
               }
            }
            §§goto(addr59);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr59:
            this.residentialComponent = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"residentialComponent",this.residentialComponent);
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_InfoLayerProductionComponent1_i() : InfoLayerProductionComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerProductionComponent = new InfoLayerProductionComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "productionComponent";
            if(_loc3_)
            {
            }
            addr59:
            this.productionComponent = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               BindingManager.executeBindings(this,"productionComponent",this.productionComponent);
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr75:
               return _loc1_;
            }
         }
         §§goto(addr59);
      }
      
      private function _PlayfieldItemUiInfolayerContent_InfoLayerShopComponent1_i() : InfoLayerShopComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerShopComponent = new InfoLayerShopComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "shopComponent";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr63);
                  }
               }
            }
         }
         this.shopComponent = _loc1_;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr63:
         BindingManager.executeBindings(this,"shopComponent",this.shopComponent);
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(_loc2_ || _loc2_)
         {
            addr73:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr83);
         }
         addr83:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_VGroup5_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_HGroup3_c()];
                  if(_loc3_)
                  {
                     _loc1_.id = "securityGroup";
                     if(_loc3_)
                     {
                     }
                     addr76:
                     this.securityGroup = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  addr71:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     §§goto(addr76);
                  }
               }
               §§goto(addr87);
            }
            BindingManager.executeBindings(this,"securityGroup",this.securityGroup);
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr71);
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _PlayfieldItemUiInfolayerContent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_LocaLabel4_i(),this._PlayfieldItemUiInfolayerContent_Group2_i(),this._PlayfieldItemUiInfolayerContent_Group3_i(),this._PlayfieldItemUiInfolayerContent_Group4_i()];
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         addr89:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc3_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "_PlayfieldItemUiInfolayerContent_LocaLabel4";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr78:
                        this._PlayfieldItemUiInfolayerContent_LocaLabel4 = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  BindingManager.executeBindings(this,"_PlayfieldItemUiInfolayerContent_LocaLabel4",this._PlayfieldItemUiInfolayerContent_LocaLabel4);
               }
               §§goto(addr89);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr89:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 36;
               if(_loc3_)
               {
               }
               addr86:
               this._PlayfieldItemUiInfolayerContent_Group2 = _loc1_;
               if(_loc3_)
               {
                  addr91:
                  BindingManager.executeBindings(this,"_PlayfieldItemUiInfolayerContent_Group2",this._PlayfieldItemUiInfolayerContent_Group2);
               }
            }
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib10_i()];
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "_PlayfieldItemUiInfolayerContent_Group2";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr86);
               }
               §§goto(addr91);
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr86);
            }
            §§goto(addr91);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr88);
            }
         }
         _loc1_.dynaLibName = "gui_infield_gui_infolayer";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "badge_fire";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "firebadge";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr98);
               }
            }
            addr88:
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               addr98:
               this.firebadge = _loc1_;
               if(!_loc3_)
               {
                  addr103:
                  BindingManager.executeBindings(this,"firebadge",this.firebadge);
               }
            }
            return _loc1_;
         }
         §§goto(addr103);
      }
      
      private function _PlayfieldItemUiInfolayerContent_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(_loc3_)
            {
               _loc1_.height = 36;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib11_i()];
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr81:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr96);
            }
            §§goto(addr86);
         }
         _loc1_.id = "_PlayfieldItemUiInfolayerContent_Group3";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr81);
               }
               §§goto(addr96);
            }
            addr86:
            this._PlayfieldItemUiInfolayerContent_Group3 = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr96:
               BindingManager.executeBindings(this,"_PlayfieldItemUiInfolayerContent_Group3",this._PlayfieldItemUiInfolayerContent_Group3);
               §§goto(addr102);
            }
            addr102:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.dynaLibName = "gui_infield_gui_infolayer";
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr100);
         }
         _loc1_.dynaBmpSourceName = "badge_police";
         if(_loc3_)
         {
            _loc1_.id = "policebadge";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr79:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr89:
                  this.policebadge = _loc1_;
                  if(_loc3_)
                  {
                     BindingManager.executeBindings(this,"policebadge",this.policebadge);
                  }
               }
               addr100:
               return _loc1_;
            }
         }
         §§goto(addr89);
      }
      
      private function _PlayfieldItemUiInfolayerContent_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(_loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.height = 36;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._PlayfieldItemUiInfolayerContent_BriskImageDynaLib12_i()];
            if(!_loc2_)
            {
               _loc1_.id = "_PlayfieldItemUiInfolayerContent_Group4";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr91);
                  }
               }
            }
            §§goto(addr81);
         }
         addr81:
         this._PlayfieldItemUiInfolayerContent_Group4 = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr91:
            BindingManager.executeBindings(this,"_PlayfieldItemUiInfolayerContent_Group4",this._PlayfieldItemUiInfolayerContent_Group4);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "badge_hospital";
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               §§goto(addr62);
            }
            _loc1_.id = "hospitalbadge";
            if(_loc3_)
            {
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               this.hospitalbadge = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
         }
         BindingManager.executeBindings(this,"hospitalbadge",this.hospitalbadge);
         addr95:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.visible = false;
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr68);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(!(_loc3_ && _loc3_))
         {
            addr68:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr81);
         }
         addr81:
         return _loc1_;
      }
      
      private function _PlayfieldItemUiInfolayerContent_InfoLayerEnergyMoodComponent1_i() : InfoLayerEnergyMoodComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerEnergyMoodComponent = new InfoLayerEnergyMoodComponent();
         if(_loc2_)
         {
            _loc1_.id = "moodEnergyComponent";
            if(_loc2_ || _loc3_)
            {
            }
            addr73:
            BindingManager.executeBindings(this,"moodEnergyComponent",this.moodEnergyComponent);
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               addr79:
               return _loc1_;
            }
            §§goto(addr73);
         }
         this.moodEnergyComponent = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         §§goto(addr73);
      }
      
      private function _PlayfieldItemUiInfolayerContent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || Boolean(this))
                  {
                     addr112:
                     §§push(0);
                     if(_loc2_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.departments.label");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"_PlayfieldItemUiInfolayerContent_LocaLabel4.text");
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                        }
                        addr98:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_ || _loc1_)
                           {
                              §§push(2);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr140);
                           }
                           addr139:
                           addr140:
                           §§pop()[§§pop()] = new Binding(this,function():Boolean
                           {
                              return hospitalbadge.includeInLayout;
                           },null,"_PlayfieldItemUiInfolayerContent_Group4.includeInLayout");
                           return result;
                           §§push(3);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return policebadge.includeInLayout;
                     },null,"_PlayfieldItemUiInfolayerContent_Group3.includeInLayout");
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr140);
                  }
                  addr81:
                  §§push(1);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return firebadge.includeInLayout;
                     },null,"_PlayfieldItemUiInfolayerContent_Group2.includeInLayout");
                     if(!_loc3_)
                     {
                        §§goto(addr98);
                     }
                  }
                  §§goto(addr112);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr81);
               }
               §§goto(addr139);
            }
            §§push(§§newactivation());
            if(_loc2_)
            {
            }
            §§goto(addr140);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§goto(addr139);
         }
         §§goto(addr140);
      }
      
      [Bindable(event="propertyChange")]
      public function get contentVGroup() : VGroup
      {
         return this._282001022contentVGroup;
      }
      
      public function set contentVGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._282001022contentVGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._282001022contentVGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentVGroup",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get firebadge() : BriskImageDynaLib
      {
         return this._284027091firebadge;
      }
      
      public function set firebadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._284027091firebadge;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._284027091firebadge = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"firebadge",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hospitalbadge() : BriskImageDynaLib
      {
         return this._1454149207hospitalbadge;
      }
      
      public function set hospitalbadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1454149207hospitalbadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1454149207hospitalbadge = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hospitalbadge",_loc2_,param1));
         addr62:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._96419224masteryGroup = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryProgressBar() : SlimProgressBarComponent
      {
         return this._350687281masteryProgressBar;
      }
      
      public function set masteryProgressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._350687281masteryProgressBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._350687281masteryProgressBar = param1;
                  if(_loc3_ || Boolean(this))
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryProgressBar",_loc2_,param1));
            }
         }
         addr62:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._85291001masteryStar0 = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85291000masteryStar1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._85291000masteryStar1 = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar1",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar2() : BriskImageDynaLib
      {
         return this._85290999masteryStar2;
      }
      
      public function set masteryStar2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85290999masteryStar2;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._85290999masteryStar2 = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar2",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._85290998masteryStar3 = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar3",_loc2_,param1));
               }
            }
         }
         addr63:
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
               if(_loc3_)
               {
               }
               addr37:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar4",_loc2_,param1));
                  }
               }
            }
            §§goto(addr51);
         }
         this._85290997masteryStar4 = param1;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStarGroup() : HGroup
      {
         return this._1694421686masteryStarGroup;
      }
      
      public function set masteryStarGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1694421686masteryStarGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._1694421686masteryStarGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStarGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodEnergyComponent() : InfoLayerEnergyMoodComponent
      {
         return this._845656926moodEnergyComponent;
      }
      
      public function set moodEnergyComponent(param1:InfoLayerEnergyMoodComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._845656926moodEnergyComponent;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this._845656926moodEnergyComponent = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodEnergyComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionAmount() : LocaLabel
      {
         return this._407317255permissionAmount;
      }
      
      public function set permissionAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._407317255permissionAmount;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionAmount",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._407317255permissionAmount = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionGroup() : VGroup
      {
         return this._1643738640permissionGroup;
      }
      
      public function set permissionGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1643738640permissionGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1643738640permissionGroup = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionIcon() : BriskImageDynaLib
      {
         return this._1438451992permissionIcon;
      }
      
      public function set permissionIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1438451992permissionIcon;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1438451992permissionIcon = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionIcon",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionLabel() : LocaLabel
      {
         return this._1639640475permissionLabel;
      }
      
      public function set permissionLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1639640475permissionLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionLabel",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._1639640475permissionLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get policebadge() : BriskImageDynaLib
      {
         return this._1595242821policebadge;
      }
      
      public function set policebadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1595242821policebadge;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1595242821policebadge = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"policebadge",_loc2_,param1));
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get productionComponent() : InfoLayerProductionComponent
      {
         return this._366670780productionComponent;
      }
      
      public function set productionComponent(param1:InfoLayerProductionComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._366670780productionComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._366670780productionComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productionComponent",_loc2_,param1));
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentialComponent() : InfoLayerResidentialComponent
      {
         return this._607607385residentialComponent;
      }
      
      public function set residentialComponent(param1:InfoLayerResidentialComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._607607385residentialComponent;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._607607385residentialComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentialComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGroup() : VGroup
      {
         return this._726395105securityGroup;
      }
      
      public function set securityGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._726395105securityGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._726395105securityGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get shopComponent() : InfoLayerShopComponent
      {
         return this._665626969shopComponent;
      }
      
      public function set shopComponent(param1:InfoLayerShopComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._665626969shopComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._665626969shopComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopComponent",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get specialGroup() : VGroup
      {
         return this._1286778554specialGroup;
      }
      
      public function set specialGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1286778554specialGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1286778554specialGroup = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialGroup",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1615133998specialtextLabel = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialtextLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

