package net.bigpoint.cityrama.model.featureScreens
{
   import flash.utils.Dictionary;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.quest.QuestGFXIDLayerConstants;
   import net.bigpoint.cityrama.model.featureScreens.vo.BigFeatureScreenVO;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureCharacterScreenVo;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenStepDataVo;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FeatureScreenProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FeatureScreenProxy";
      
      public static const FEATURE_NEEDS:String = "FEATURE_NEEDS";
      
      public static const FEATURE_PERMISSIONS:String = "FEATURE_PERMISSIONS";
      
      public static const FEATURE_BALANCE:String = "FEATURE_BALANCE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "FeatureScreenProxy";
         if(_loc1_)
         {
            FEATURE_NEEDS = "FEATURE_NEEDS";
            if(_loc2_ && FeatureScreenProxy)
            {
            }
         }
         FEATURE_PERMISSIONS = "FEATURE_PERMISSIONS";
         if(_loc1_)
         {
            FEATURE_BALANCE = "FEATURE_BALANCE";
         }
      }
      
      private var _featureScreenVoDic:Dictionary;
      
      private var _featureCharacterScreenVoDic:Dictionary;
      
      private var _bigFeatureScreenVoDic:Dictionary;
      
      public function FeatureScreenProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            super(param1,param2);
            if(_loc3_ && Boolean(param2))
            {
            }
            §§goto(addr57);
         }
         this._featureScreenVoDic = new Dictionary();
         if(!(_loc3_ && Boolean(this)))
         {
            addr57:
            this._bigFeatureScreenVoDic = new Dictionary();
            if(!(_loc3_ && Boolean(param2)))
            {
               addr68:
               this._featureCharacterScreenVoDic = new Dictionary();
            }
            return;
         }
         §§goto(addr68);
      }
      
      public function getFeatureScreenVo(param1:String) : FeatureScreenVo
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(this._featureScreenVoDic[param1] == null)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr38);
         }
         this.fillFeatureScreenVoDic(param1);
         addr38:
         return this._featureScreenVoDic[param1];
      }
      
      public function getFeatureCharacterScreenVo(param1:Number) : FeatureCharacterScreenVo
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._featureCharacterScreenVoDic[param1] == null)
            {
               if(!_loc3_)
               {
                  this.fillFeatureCharacterDic(param1);
               }
            }
         }
         return this._featureCharacterScreenVoDic[param1];
      }
      
      public function getBigFeatureScreenVo(param1:Number) : BigFeatureScreenVO
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(this._bigFeatureScreenVoDic[param1] == null)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr43);
         }
         this.fillBigFeatureDic(param1);
         addr43:
         return this._bigFeatureScreenVoDic[param1];
      }
      
      private function fillBigFeatureDic(param1:Number) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:BigFeatureScreenVO = new BigFeatureScreenVO();
         var _loc3_:String = "rcl.featurescreens.infrastructure.";
         var _loc4_:* = param1;
         if(_loc5_ || Boolean(this))
         {
            §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_GRADES);
            if(_loc5_)
            {
               §§push(_loc4_);
               if(!_loc6_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                           addr1515:
                        }
                     }
                     else
                     {
                        addr1320:
                        §§push(1);
                        if(!_loc5_)
                        {
                           addr1414:
                        }
                     }
                  }
                  else
                  {
                     §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SUCCESS_CHANCE);
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§push(_loc4_);
                        if(_loc5_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr1320);
                              }
                              else
                              {
                                 addr1454:
                                 §§push(7);
                                 if(!(_loc5_ || Boolean(this)))
                                 {
                                    addr1573:
                                 }
                              }
                           }
                           else
                           {
                              §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_FEATURE_SECURITY_DEVICES);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§push(_loc4_);
                                 if(_loc5_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc6_)
                                       {
                                          §§push(2);
                                          if(!(_loc5_ || Boolean(this)))
                                          {
                                             §§goto(addr1515);
                                          }
                                       }
                                       else
                                       {
                                          addr1507:
                                          §§push(9);
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr1515);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_BOOSTERPACKS);
                                       if(!_loc6_)
                                       {
                                          §§push(_loc4_);
                                          if(_loc6_ && Boolean(this))
                                          {
                                          }
                                          addr1547:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc5_)
                                             {
                                                addr1550:
                                                §§push(11);
                                                if(!(_loc6_ && Boolean(_loc3_)))
                                                {
                                                   addr1565:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(QuestGFXIDLayerConstants.BIG_FEATURE_MASTERY);
                                          }
                                          addr1570:
                                          §§push(12);
                                          if(!_loc6_)
                                          {
                                             §§goto(addr1573);
                                          }
                                       }
                                       addr1569:
                                       if(§§pop() === _loc4_)
                                       {
                                          §§goto(addr1570);
                                       }
                                       else
                                       {
                                          §§push(13);
                                       }
                                    }
                                 }
                                 addr1384:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc5_ || Boolean(_loc2_))
                                    {
                                       §§push(4);
                                       if(!(_loc5_ || Boolean(_loc3_)))
                                       {
                                          §§goto(addr1573);
                                       }
                                       else
                                       {
                                          addr1400:
                                       }
                                    }
                                    else
                                    {
                                       addr1531:
                                       §§push(10);
                                       if(_loc6_)
                                       {
                                          §§goto(addr1565);
                                       }
                                       else
                                       {
                                          addr1534:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_EFFECTS);
                                    if(_loc5_)
                                    {
                                    }
                                    addr1472:
                                    §§push(_loc4_);
                                    if(_loc5_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc6_)
                                          {
                                             addr1478:
                                             §§push(8);
                                             if(_loc6_)
                                             {
                                                §§goto(addr1565);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PF2_BRIDGE);
                                          if(_loc5_ || Boolean(_loc2_))
                                          {
                                          }
                                          addr1544:
                                          §§push(_loc4_);
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr1569);
                                       }
                                       §§goto(addr1570);
                                    }
                                    §§goto(addr1547);
                                 }
                              }
                              §§push(_loc4_);
                              if(_loc5_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc6_)
                                    {
                                       §§goto(addr1454);
                                    }
                                 }
                                 else
                                 {
                                    §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_MANAGEMENT_LAYER);
                                    if(_loc5_ || Boolean(param1))
                                    {
                                    }
                                    §§goto(addr1569);
                                 }
                              }
                              addr1499:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc6_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr1507);
                                 }
                                 else
                                 {
                                    §§goto(addr1531);
                                 }
                              }
                              else
                              {
                                 §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PF2_COASTAL_BUILDINGS);
                                 if(!_loc6_)
                                 {
                                    §§push(_loc4_);
                                    if(!(_loc6_ && Boolean(param1)))
                                    {
                                       addr1528:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc6_)
                                          {
                                             §§goto(addr1531);
                                          }
                                       }
                                       else
                                       {
                                          §§push(QuestGFXIDLayerConstants.BIG_FEATURE_SUBLEVEL);
                                          if(!(_loc6_ && Boolean(this)))
                                          {
                                             §§goto(addr1544);
                                          }
                                       }
                                    }
                                    §§goto(addr1547);
                                 }
                                 §§goto(addr1569);
                              }
                           }
                        }
                        addr1427:
                        if(§§pop() === §§pop())
                        {
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(6);
                              if(_loc6_ && Boolean(this))
                              {
                                 §§goto(addr1534);
                              }
                           }
                           else
                           {
                              §§goto(addr1478);
                           }
                        }
                        else
                        {
                           §§push(QuestGFXIDLayerConstants.BIG_FEATURE_CAPITALISTS);
                           if(_loc5_)
                           {
                              addr1448:
                              §§push(_loc4_);
                              if(!_loc6_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc5_)
                                    {
                                       §§goto(addr1454);
                                    }
                                    else
                                    {
                                       §§goto(addr1550);
                                    }
                                 }
                                 else
                                 {
                                    §§push(QuestGFXIDLayerConstants.BIG_FEATURE_PRODUCTION_POINTS);
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr1472);
                                    }
                                 }
                              }
                              §§goto(addr1499);
                           }
                           §§goto(addr1569);
                        }
                     }
                     §§push(_loc4_);
                     if(!_loc6_)
                     {
                        §§goto(addr1427);
                     }
                     §§goto(addr1528);
                  }
                  §§goto(addr1578);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc5_)
                  {
                     §§push(3);
                     if(!(_loc5_ || Boolean(_loc3_)))
                     {
                        §§goto(addr1400);
                     }
                  }
                  else
                  {
                     §§goto(addr1531);
                  }
               }
               else
               {
                  §§push(QuestGFXIDLayerConstants.IMPROVEMENT_FEATURE_CURSOR_MODE);
                  if(_loc5_)
                  {
                     §§push(_loc4_);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§goto(addr1384);
                     }
                     §§goto(addr1547);
                  }
                  §§goto(addr1448);
               }
               §§goto(addr1578);
            }
            §§push(_loc4_);
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§goto(addr1499);
            }
            §§goto(addr1569);
         }
         §§push(5);
         if(_loc5_)
         {
            §§goto(addr1414);
         }
         else
         {
            §§goto(addr1534);
         }
      }
      
      private function fillFeatureCharacterDic(param1:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FeatureCharacterScreenVo = null;
         var _loc3_:* = param1;
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(_loc3_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(_loc4_)
                        {
                        }
                     }
                     else
                     {
                        addr815:
                        §§push(4);
                        if(_loc5_)
                        {
                           addr818:
                        }
                     }
                  }
                  else
                  {
                     §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_EDUCATION);
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(_loc3_);
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                           else
                           {
                              §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_KAIDEN_FRIENDS);
                              if(_loc4_)
                              {
                              }
                              addr809:
                              §§push(_loc3_);
                              if(!_loc4_)
                              {
                                 addr812:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc5_)
                                    {
                                       §§goto(addr815);
                                    }
                                 }
                                 else
                                 {
                                    addr828:
                                    §§push(QuestGFXIDLayerConstants.CHARACTER_SARIKA_INTRODUCTION);
                                    §§push(_loc3_);
                                 }
                              }
                              if(§§pop() !== §§pop())
                              {
                                 §§push(6);
                              }
                           }
                           addr830:
                           §§push(5);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              addr838:
                           }
                        }
                        addr764:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(2);
                              if(!_loc5_)
                              {
                                 §§goto(addr838);
                              }
                           }
                           else
                           {
                              §§goto(addr815);
                           }
                        }
                        else
                        {
                           §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICE);
                           if(_loc5_)
                           {
                              §§push(_loc3_);
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr812);
                           }
                           §§goto(addr809);
                        }
                     }
                  }
                  §§goto(addr843);
               }
               addr783:
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(3);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr843);
               }
               else
               {
                  §§push(QuestGFXIDLayerConstants.INFRASTRUCTURE_INTRODUCTION_POLICECHIEF);
                  if(_loc5_ || Boolean(this))
                  {
                     §§goto(addr809);
                  }
                  §§goto(addr828);
               }
            }
            §§push(_loc3_);
            if(!_loc4_)
            {
               §§goto(addr764);
            }
            §§goto(addr783);
         }
         §§push(1);
         if(_loc4_ && Boolean(_loc3_))
         {
            §§goto(addr818);
         }
         addr843:
         switch(§§pop())
         {
            case 0:
               _loc2_ = new FeatureCharacterScreenVo();
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  _loc2_.layerStyleName = "infrastructurekaidenintro";
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     _loc2_.title = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.title");
                     if(_loc5_)
                     {
                        _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.flavour");
                        if(_loc5_)
                        {
                           _loc2_.buttonLabel = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.button");
                           if(!(_loc4_ && Boolean(this)))
                           {
                              _loc2_.buttonTooltip = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.button.tooltip");
                              if(_loc5_ || Boolean(this))
                              {
                                 _loc2_.characterName = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.charName");
                                 if(_loc5_)
                                 {
                                 }
                              }
                              addr119:
                              _loc2_.smallGfxLeft = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_firedept");
                              if(_loc5_)
                              {
                              }
                              break;
                           }
                           _loc2_.smallGfxRight = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_catshot");
                           if(_loc5_)
                           {
                              addr845:
                              this._featureCharacterScreenVoDic[param1] = _loc2_;
                              addr135:
                              break;
                              addr135:
                           }
                           break;
                        }
                     }
                     addr103:
                     _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_kaiden");
                     if(_loc4_)
                     {
                     }
                     §§goto(addr135);
                  }
                  _loc2_.mainLayerText = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenintro","rcl.miniLayer.infrastructurekaidenintro.maintext");
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr103);
                  }
                  §§goto(addr119);
               }
               _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_gradeshot");
               if(_loc5_)
               {
                  §§goto(addr119);
               }
               §§goto(addr135);
            case 1:
               _loc2_ = new FeatureCharacterScreenVo();
               if(_loc5_)
               {
                  _loc2_.layerStyleName = "infrastructureeducationintro";
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     _loc2_.title = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.title");
                     if(_loc5_ || Boolean(_loc2_))
                     {
                     }
                     addr237:
                     _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_academy");
                     §§goto(addr845);
                  }
                  _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.flavour");
                  if(_loc5_)
                  {
                     _loc2_.buttonLabel = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.button");
                     if(_loc5_)
                     {
                        _loc2_.buttonTooltip = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.button.tooltip");
                        if(_loc5_ || Boolean(this))
                        {
                           _loc2_.characterName = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.charName");
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              _loc2_.mainLayerText = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.maintext");
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        §§goto(addr237);
                     }
                     _loc2_.mainLayerTextHeader = LocaUtils.getString("rcl.miniLayer.infrastructureeducationintro","rcl.miniLayer.infrastructureeducationintro.maintextHeader");
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr237);
               }
               _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_teacher");
               if(_loc5_)
               {
               }
               §§goto(addr237);
            case 2:
               _loc2_ = new FeatureCharacterScreenVo();
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc2_.layerStyleName = "infrastructurekaidenintro";
                  if(!_loc4_)
                  {
                     _loc2_.title = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.title");
                     if(_loc5_)
                     {
                        _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.flavour");
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           _loc2_.buttonLabel = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.button");
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              _loc2_.buttonTooltip = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.button.tooltip");
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              addr337:
                              _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_kaiden");
                              if(!_loc4_)
                              {
                                 _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_kaidenandco");
                              }
                              §§goto(addr845);
                           }
                        }
                        _loc2_.characterName = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.charName");
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                     }
                     _loc2_.mainLayerText = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.maintext");
                     if(_loc5_)
                     {
                     }
                     §§goto(addr337);
                  }
               }
               _loc2_.mainLayerTextHeader = LocaUtils.getString("rcl.miniLayer.infrastructurekaidenandcointro","rcl.miniLayer.infrastructurekaidenandcointro.maintextHeader");
               if(_loc5_)
               {
               }
               §§goto(addr337);
            case 3:
               _loc2_ = new FeatureCharacterScreenVo();
               if(!_loc4_)
               {
                  _loc2_.layerStyleName = "infrastructurekaidenintro";
                  if(!_loc4_)
                  {
                     _loc2_.title = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.title");
                     if(_loc5_ || Boolean(this))
                     {
                        _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.flavour");
                        if(_loc5_)
                        {
                           _loc2_.buttonLabel = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.button");
                           if(_loc5_)
                           {
                           }
                        }
                     }
                     _loc2_.buttonTooltip = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.button.tooltip");
                     if(_loc4_ && Boolean(_loc3_))
                     {
                     }
                     addr455:
                     _loc2_.smallGfxLeft = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_policedept");
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr845);
                  }
                  _loc2_.characterName = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.charName");
                  if(_loc5_)
                  {
                     _loc2_.mainLayerText = LocaUtils.getString("rcl.miniLayer.infrastructurepoliceintro","rcl.miniLayer.infrastructurepoliceintro.maintext");
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_sarika_crime");
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                     }
                     §§goto(addr455);
                  }
                  _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_cctv");
                  if(_loc5_)
                  {
                     §§goto(addr455);
                  }
               }
               _loc2_.smallGfxRight = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_catshot");
               §§goto(addr455);
            case 4:
               _loc2_ = new FeatureCharacterScreenVo();
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc2_.layerStyleName = "infrastructurekaidenintro";
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     _loc2_.title = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.title");
                     if(!_loc4_)
                     {
                        _loc2_.flavourText = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.flavour");
                        if(_loc5_)
                        {
                           _loc2_.buttonLabel = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.button");
                           if(_loc5_ || Boolean(_loc2_))
                           {
                           }
                           addr563:
                           _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_chief");
                           if(_loc5_ || Boolean(_loc3_))
                           {
                           }
                           addr582:
                           §§goto(addr845);
                        }
                        addr539:
                        _loc2_.characterName = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.charName");
                        if(_loc4_)
                        {
                        }
                        §§goto(addr582);
                     }
                     _loc2_.buttonTooltip = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.button.tooltip");
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§goto(addr539);
                     }
                  }
                  _loc2_.mainLayerText = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.maintext");
                  if(!_loc4_)
                  {
                     _loc2_.mainLayerTextHeader = LocaUtils.getString("rcl.miniLayer.infrastructurepolicechiefintro","rcl.miniLayer.infrastructurepolicechiefintro.maintextHeader");
                     if(_loc4_)
                     {
                     }
                     §§goto(addr563);
                  }
               }
               _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_chiefandco");
               §§goto(addr563);
            case 5:
               _loc2_ = new FeatureCharacterScreenVo();
               if(_loc5_ || Boolean(this))
               {
                  _loc2_.layerStyleName = "infrastructurekaidenintro";
                  if(_loc5_)
                  {
                     _loc2_.title = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.title.capital");
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc2_.flavourText = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.bubbleText");
                        if(_loc4_)
                        {
                        }
                     }
                     _loc2_.buttonLabel = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.button");
                     if(!(_loc4_ && Boolean(this)))
                     {
                        _loc2_.buttonTooltip = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.button.tooltip");
                        if(!_loc4_)
                        {
                           _loc2_.characterName = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.characterName");
                           if(_loc4_)
                           {
                           }
                        }
                        addr687:
                        _loc2_.smallGfxRight = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_needShot");
                     }
                  }
                  addr666:
                  _loc2_.mainGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_needProtest");
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     addr679:
                     _loc2_.smallGfxLeft = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_noNeedShot");
                     if(_loc5_)
                     {
                     }
                  }
                  §§goto(addr687);
               }
               _loc2_.mainLayerText = LocaUtils.getString("rcl.featurescreens.character.sarika","rcl.featurescreens.character.sarika.mainText");
               if(!_loc4_)
               {
                  _loc2_.characterGfx = new BriskDynaVo("gui_popup_infrastructurequestscreens","iquest_sarika_needs");
                  if(_loc5_)
                  {
                     §§goto(addr666);
                  }
                  §§goto(addr687);
               }
               §§goto(addr679);
            default:
               §§goto(addr845);
         }
      }
      
      private function fillFeatureScreenVoDic(param1:String) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc2_:Object = null;
         var _loc3_:Vector.<FeatureScreenStepDataVo> = null;
         var _loc4_:* = 0;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc7_:* = null;
         var _loc8_:* = null;
         var _loc9_:* = null;
         var _loc10_:* = param1;
         if(_loc12_ || Boolean(this))
         {
            §§push(FEATURE_NEEDS);
            if(_loc12_)
            {
               §§push(_loc10_);
               if(_loc12_ || Boolean(_loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc11_)
                     {
                        §§push(0);
                        if(_loc11_ && Boolean(param1))
                        {
                           addr885:
                        }
                     }
                     else
                     {
                        addr870:
                        §§push(1);
                        if(!(_loc11_ && Boolean(_loc3_)))
                        {
                           §§goto(addr885);
                        }
                     }
                  }
                  else
                  {
                     §§push(FEATURE_PERMISSIONS);
                     if(_loc12_)
                     {
                     }
                     addr887:
                     if(§§pop() !== _loc10_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr897);
               }
               addr867:
               if(§§pop() === §§pop())
               {
                  if(_loc12_)
                  {
                     §§goto(addr870);
                  }
                  §§goto(addr897);
               }
               else
               {
                  §§goto(addr887);
                  §§push(FEATURE_BALANCE);
               }
            }
            §§push(_loc10_);
            if(_loc12_ || Boolean(this))
            {
               §§goto(addr867);
            }
            §§goto(addr887);
         }
         §§push(2);
         if(_loc12_)
         {
         }
         addr897:
         loop32:
         switch(§§pop())
         {
            case 0:
               _loc2_ = new Object();
               if(_loc12_)
               {
                  _loc2_.title = ResourceManager.getInstance().getString(String("rcl.featurescreens.needs"),String("rcl.featurescreens.needs.title"));
                  if(_loc12_ || Boolean(_loc2_))
                  {
                  }
                  addr81:
                  _loc2_.stepAmount = 6;
                  _loc3_ = new Vector.<FeatureScreenStepDataVo>();
                  if(_loc12_ || Boolean(this))
                  {
                     §§push(1);
                     if(!_loc11_)
                     {
                        _loc4_ = §§pop();
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           addr318:
                           while(true)
                           {
                              §§push(_loc4_);
                           }
                           addr318:
                        }
                        addr329:
                        _loc2_.feature = FEATURE_NEEDS;
                        if(!_loc11_)
                        {
                           addr899:
                           this._featureScreenVoDic[param1] = new FeatureScreenVo(_loc2_);
                           break;
                           addr334:
                        }
                        break;
                     }
                     loop1:
                     while(true)
                     {
                        if(§§pop() > _loc2_.stepAmount)
                        {
                           if(!_loc11_)
                           {
                              addr324:
                              _loc2_.steps = _loc3_;
                              if(_loc12_)
                              {
                                 break;
                              }
                           }
                        }
                        else
                        {
                           §§push("rcl.featurescreens.needs.title.step");
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(_loc4_);
                              if(!_loc11_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc11_ && Boolean(_loc3_)))
                                    {
                                       _loc5_ = §§pop();
                                       if(_loc12_ || Boolean(_loc2_))
                                       {
                                          §§push(ResourceManager.getInstance());
                                          if(!_loc11_)
                                          {
                                             §§push(§§pop().getString(String("rcl.featurescreens.needs"),String(_loc5_)));
                                             if(_loc12_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc11_)
                                                {
                                                   _loc6_ = §§pop();
                                                   if(_loc12_ || Boolean(this))
                                                   {
                                                   }
                                                   while(true)
                                                   {
                                                      addr305:
                                                      loop8:
                                                      while(true)
                                                      {
                                                         _loc3_.push(new FeatureScreenStepDataVo("gui_popups_features_steps",_loc9_,_loc6_,_loc8_));
                                                         if(_loc12_)
                                                         {
                                                            while(true)
                                                            {
                                                               _loc4_++;
                                                               if(_loc11_)
                                                               {
                                                                  break loop8;
                                                               }
                                                               §§goto(addr318);
                                                            }
                                                            addr315:
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   addr272:
                                                }
                                                while(true)
                                                {
                                                   _loc8_ = §§pop();
                                                   if(!_loc11_)
                                                   {
                                                      §§push("need_step");
                                                      if(!(_loc11_ && Boolean(this)))
                                                      {
                                                         addr231:
                                                         while(true)
                                                         {
                                                            §§push(_loc4_);
                                                         }
                                                         addr231:
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc12_)
                                                         {
                                                         }
                                                         addr301:
                                                         while(true)
                                                         {
                                                            §§push(§§pop());
                                                            addr302:
                                                            while(true)
                                                            {
                                                               _loc8_ = §§pop();
                                                               if(_loc11_)
                                                               {
                                                                  break loop1;
                                                               }
                                                               §§goto(addr305);
                                                            }
                                                         }
                                                      }
                                                      addr233:
                                                   }
                                                   §§goto(addr318);
                                                }
                                                addr220:
                                             }
                                             while(true)
                                             {
                                                _loc7_ = §§pop();
                                                if(!_loc11_)
                                                {
                                                   §§push(ResourceManager.getInstance());
                                                   if(!_loc11_)
                                                   {
                                                      §§push(§§pop().getString(String("rcl.featurescreens.needs"),String(_loc7_)));
                                                      if(_loc12_ || Boolean(_loc3_))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc12_)
                                                         {
                                                            §§goto(addr220);
                                                         }
                                                         while(true)
                                                         {
                                                            _loc8_ = §§pop();
                                                            if(_loc12_ || Boolean(_loc3_))
                                                            {
                                                               §§goto(addr272);
                                                            }
                                                         }
                                                         addr264:
                                                      }
                                                      §§goto(addr302);
                                                   }
                                                }
                                                §§goto(addr315);
                                             }
                                             addr196:
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop().getString(String("rcl.featurescreens.needs"),String("rcl.featurescreens.needs.text.step3.new")));
                                             if(!_loc11_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc11_)
                                                {
                                                   §§goto(addr264);
                                                }
                                                §§goto(addr305);
                                             }
                                             §§goto(addr301);
                                          }
                                          addr252:
                                       }
                                       §§goto(addr324);
                                    }
                                    while(true)
                                    {
                                       _loc9_ = §§pop();
                                       if(_loc12_)
                                       {
                                          §§push(_loc4_);
                                          if(!_loc11_)
                                          {
                                             §§push(3);
                                             if(!_loc11_)
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!_loc12_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(ResourceManager.getInstance());
                                                   if(!_loc11_)
                                                   {
                                                      §§goto(addr252);
                                                   }
                                                   else
                                                   {
                                                      addr287:
                                                      §§push(§§pop().getString(String("rcl.featurescreens.needs"),String("rcl.featurescreens.needs.text.step4.new")));
                                                      if(_loc12_ || Boolean(param1))
                                                      {
                                                         §§goto(addr301);
                                                      }
                                                   }
                                                   §§goto(addr302);
                                                }
                                                else
                                                {
                                                   §§push(_loc4_);
                                                   if(_loc11_)
                                                   {
                                                      continue loop1;
                                                   }
                                                }
                                                §§goto(addr305);
                                             }
                                             addr277:
                                             if(§§pop() == §§pop())
                                             {
                                                if(!(_loc11_ && Boolean(_loc2_)))
                                                {
                                                   §§goto(addr287);
                                                   §§push(ResourceManager.getInstance());
                                                }
                                                break loop32;
                                             }
                                             §§goto(addr305);
                                          }
                                          §§goto(addr277);
                                          §§push(4);
                                       }
                                       break;
                                    }
                                    §§goto(addr324);
                                 }
                              }
                              while(true)
                              {
                                 §§goto(addr233);
                              }
                              addr232:
                           }
                           while(true)
                           {
                              §§push(_loc4_);
                              if(!_loc11_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc11_ && Boolean(this)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc11_ && Boolean(param1)))
                                    {
                                       §§goto(addr196);
                                    }
                                    §§goto(addr302);
                                 }
                                 §§goto(addr231);
                              }
                              §§goto(addr232);
                           }
                           addr177:
                        }
                        §§goto(addr334);
                     }
                     §§goto(addr329);
                  }
                  while(true)
                  {
                     §§push("rcl.featurescreens.needs.text.step");
                     if(!(_loc11_ && Boolean(_loc2_)))
                     {
                        §§goto(addr177);
                     }
                     §§goto(addr231);
                  }
               }
               _loc2_.flavour = ResourceManager.getInstance().getString(String("rcl.featurescreens.needs"),String("rcl.featurescreens.needs.flavorText.new"));
               if(_loc12_ || Boolean(this))
               {
               }
               §§goto(addr81);
            case 1:
               _loc2_ = new Object();
               if(!(_loc11_ && Boolean(param1)))
               {
                  _loc2_.title = ResourceManager.getInstance().getString(String("rcl.featurescreens.permissions"),String("rcl.featurescreens.permissions.title"));
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     _loc2_.flavour = ResourceManager.getInstance().getString(String("rcl.featurescreens.permissions"),String("rcl.featurescreens.permissions.flavorText"));
                     if(_loc11_)
                     {
                     }
                  }
                  _loc2_.stepAmount = 5;
               }
               _loc3_ = new Vector.<FeatureScreenStepDataVo>();
               if(_loc12_)
               {
                  §§push(1);
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     _loc4_ = §§pop();
                     if(_loc11_)
                     {
                     }
                     while(true)
                     {
                        §§push(ResourceManager.getInstance());
                        if(!(_loc11_ && Boolean(this)))
                        {
                           §§push(§§pop().getString(String("rcl.featurescreens.permissions"),String(_loc5_)));
                           if(!(_loc11_ && Boolean(_loc2_)))
                           {
                              loop18:
                              while(true)
                              {
                                 §§push(§§pop());
                                 if(_loc12_)
                                 {
                                    _loc6_ = §§pop();
                                    if(_loc12_ || Boolean(_loc2_))
                                    {
                                       §§push("rcl.featurescreens.permissions.text.step");
                                       if(_loc12_)
                                       {
                                          §§push(_loc4_);
                                          if(_loc12_)
                                          {
                                             while(true)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc11_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc12_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                             }
                                             addr474:
                                          }
                                          while(true)
                                          {
                                             §§push(§§pop() + §§pop());
                                             addr535:
                                             while(true)
                                             {
                                                §§push(§§pop());
                                                addr536:
                                                addr568:
                                                while(true)
                                                {
                                                   _loc9_ = §§pop();
                                                   if(!(_loc11_ && Boolean(this)))
                                                   {
                                                      _loc3_.push(new FeatureScreenStepDataVo("gui_popups_features_steps",_loc9_,_loc6_,_loc8_));
                                                      addr557:
                                                      if(!_loc11_)
                                                      {
                                                         _loc4_++;
                                                         if(_loc11_)
                                                         {
                                                         }
                                                         addr578:
                                                         _loc2_.feature = FEATURE_PERMISSIONS;
                                                         break loop18;
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(_loc4_);
                                                      }
                                                      addr557:
                                                   }
                                                   break;
                                                }
                                                _loc2_.steps = _loc3_;
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   §§goto(addr578);
                                                }
                                                break loop18;
                                             }
                                          }
                                          addr534:
                                       }
                                       while(true)
                                       {
                                          §§goto(addr534);
                                       }
                                       addr533:
                                    }
                                    break;
                                 }
                                 addr514:
                                 while(true)
                                 {
                                    §§push(§§pop());
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                       _loc8_ = §§pop();
                                       if(!_loc11_)
                                       {
                                          §§push("permissions_step");
                                          if(_loc12_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr533);
                                          }
                                          §§goto(addr535);
                                       }
                                       §§goto(addr557);
                                    }
                                    §§goto(addr536);
                                 }
                              }
                              addr581:
                              §§goto(addr899);
                              addr457:
                           }
                           while(true)
                           {
                              _loc7_ = §§pop();
                              if(_loc12_ || Boolean(_loc2_))
                              {
                                 §§push(ResourceManager.getInstance());
                              }
                              §§goto(addr568);
                           }
                        }
                        while(true)
                        {
                           §§push(§§pop().getString(String("rcl.featurescreens.permissions"),String(_loc7_)));
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              §§goto(addr514);
                           }
                           §§goto(addr536);
                        }
                     }
                     addr427:
                  }
                  while(true)
                  {
                     if(§§pop() > _loc2_.stepAmount)
                     {
                        if(_loc11_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr581);
                     }
                     else
                     {
                        §§push("rcl.featurescreens.permissions.title.step");
                        if(_loc12_ || Boolean(param1))
                        {
                           §§push(_loc4_);
                           if(_loc12_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc12_ || Boolean(_loc2_))
                              {
                              }
                              §§goto(addr535);
                           }
                           §§goto(addr474);
                        }
                        §§push(§§pop());
                        if(!_loc11_)
                        {
                           _loc5_ = §§pop();
                           if(_loc12_)
                           {
                              §§goto(addr427);
                           }
                           §§goto(addr578);
                        }
                        §§goto(addr457);
                     }
                  }
               }
               §§goto(addr557);
            case 2:
               _loc2_ = new Object();
               if(_loc12_ || Boolean(_loc3_))
               {
                  _loc2_.title = ResourceManager.getInstance().getString(String("rcl.featurescreens.balance"),String("rcl.featurescreens.balance.title"));
                  if(_loc12_)
                  {
                     _loc2_.flavour = ResourceManager.getInstance().getString(String("rcl.featurescreens.balance"),String("rcl.featurescreens.balance.flavorText"));
                     if(_loc12_ || Boolean(_loc2_))
                     {
                     }
                  }
                  _loc2_.stepAmount = 6;
               }
               _loc3_ = new Vector.<FeatureScreenStepDataVo>();
               if(_loc12_ || Boolean(param1))
               {
                  §§push(1);
                  if(!_loc11_)
                  {
                     _loc4_ = §§pop();
                     if(!_loc11_)
                     {
                        while(true)
                        {
                           §§push(_loc4_);
                        }
                        addr797:
                     }
                     while(true)
                     {
                        _loc4_++;
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           §§goto(addr797);
                        }
                        break;
                     }
                     addr821:
                     §§goto(addr899);
                     addr789:
                  }
                  while(true)
                  {
                     if(§§pop() > _loc2_.stepAmount)
                     {
                        if(_loc12_ || Boolean(_loc2_))
                        {
                           addr808:
                           _loc2_.steps = _loc3_;
                           if(_loc11_ && Boolean(param1))
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push("rcl.featurescreens.balance.title.step");
                        if(!_loc11_)
                        {
                           §§push(_loc4_);
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop() + §§pop());
                              if(!_loc11_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    _loc5_ = §§pop();
                                    if(!_loc11_)
                                    {
                                       §§push(ResourceManager.getInstance());
                                       if(_loc12_)
                                       {
                                          §§push(§§pop().getString(String("rcl.featurescreens.balance"),String(_loc5_)));
                                          if(_loc12_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                             if(_loc11_ && Boolean(param1))
                                             {
                                             }
                                             addr771:
                                             _loc9_ = §§pop();
                                             if(_loc12_ || Boolean(_loc3_))
                                             {
                                                addr779:
                                                _loc3_.push(new FeatureScreenStepDataVo("gui_popups_features_steps",_loc9_,_loc6_,_loc8_));
                                                if(!_loc12_)
                                                {
                                                   §§goto(addr808);
                                                }
                                             }
                                          }
                                          _loc6_ = §§pop();
                                          if(_loc12_ || Boolean(_loc2_))
                                          {
                                             §§push("rcl.featurescreens.balance.text.step");
                                             if(_loc12_ || Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr808);
                                       }
                                       addr735:
                                       §§push(§§pop().getString(String("rcl.featurescreens.balance"),String(_loc7_)));
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                       }
                                       addr757:
                                       _loc8_ = §§pop();
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                          §§push("balance_step");
                                          if(_loc11_)
                                          {
                                          }
                                          addr770:
                                          §§goto(addr771);
                                          §§push(§§pop());
                                       }
                                       §§goto(addr779);
                                    }
                                    §§goto(addr789);
                                 }
                                 §§push(§§pop());
                                 if(_loc12_ || Boolean(param1))
                                 {
                                    §§goto(addr757);
                                 }
                                 §§goto(addr771);
                              }
                              §§push(_loc4_);
                              if(_loc12_ || Boolean(this))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc12_)
                                 {
                                    §§push(§§pop());
                                    if(_loc12_)
                                    {
                                       _loc7_ = §§pop();
                                       if(_loc11_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr735);
                                       §§push(ResourceManager.getInstance());
                                    }
                                    §§goto(addr771);
                                 }
                                 §§goto(addr770);
                              }
                           }
                           addr769:
                           §§goto(addr770);
                           §§push(§§pop() + §§pop());
                        }
                        §§goto(addr769);
                        §§push(_loc4_);
                     }
                     §§goto(addr821);
                  }
               }
               _loc2_.feature = FEATURE_BALANCE;
               §§goto(addr821);
            default:
               §§goto(addr899);
         }
      }
   }
}

