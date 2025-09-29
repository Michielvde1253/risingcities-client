package net.bigpoint.cityrama.model.improvement
{
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.improvement.vo.ResidentialImprovementViewVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementMiniLayerVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementReplacementMiniLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.residentialBook.vo.ImprovementSlotComponentVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemImprovementSlotDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.vo.ImprovementInventoryViewVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ImprovementLayerProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ImprovementLayerProxy";
      
      public static const SIZE_SMALL:String = "SIZE_SMALL";
      
      public static const SIZE_MINI:String = "SIZE_MINI";
      
      public static const SIZE_BIG:String = "SIZE_BIG";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ImprovementLayerProxy";
         if(_loc2_ || _loc2_)
         {
            SIZE_SMALL = "SIZE_SMALL";
            if(_loc2_ || ImprovementLayerProxy)
            {
               SIZE_MINI = "SIZE_MINI";
               if(_loc2_ || _loc2_)
               {
               }
            }
         }
         SIZE_BIG = "SIZE_BIG";
      }
      
      private var _pGSP:PlayerGoodsStockProxy;
      
      private var _gCP:GameConfigProxy;
      
      private var _timP:TimerProxy;
      
      private var _pResP:PlayerResourceProxy;
      
      public function ImprovementLayerProxy(param1:String = "ImprovementLayerProxy", param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(param1,param2);
         }
      }
      
      public static function improvementGfx(param1:ConfigImprovementDTO, param2:String = "SIZE_SMALL") : BriskDynaVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = param2;
         if(!_loc5_)
         {
            §§push(SIZE_MINI);
            if(_loc4_ || Boolean(param1))
            {
               §§push(_loc3_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ || ImprovementLayerProxy))
                     {
                        addr113:
                        §§push(1);
                        if(!(_loc4_ || Boolean(param1)))
                        {
                           addr140:
                        }
                     }
                  }
                  else
                  {
                     §§push(SIZE_SMALL);
                     if(_loc4_ || ImprovementLayerProxy)
                     {
                     }
                     addr130:
                     if(§§pop() === _loc3_)
                     {
                        addr132:
                        §§push(2);
                        if(_loc4_ || Boolean(param1))
                        {
                           §§goto(addr140);
                        }
                     }
                     else
                     {
                        §§push(3);
                     }
                  }
                  addr145:
                  switch(§§pop())
                  {
                     case 0:
                        §§push(§§findproperty(BriskDynaVo));
                        §§push("gui_improvements_small");
                        §§push("improvement_mini_");
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(§§pop() + param1.gfxId);
                        }
                        return new §§pop().BriskDynaVo(§§pop(),§§pop());
                     case 1:
                        §§push(§§findproperty(BriskDynaVo));
                        §§push("gui_improvements_small");
                        §§push("improvement_small_");
                        if(!_loc5_)
                        {
                           §§push(§§pop() + param1.gfxId);
                        }
                        return new §§pop().BriskDynaVo(§§pop(),§§pop());
                     case 2:
                        §§push(§§findproperty(BriskDynaVo));
                        §§push("gui_improvements_big");
                        §§push("improvement_big_");
                        if(_loc4_)
                        {
                           §§push(§§pop() + param1.gfxId);
                        }
                        return new §§pop().BriskDynaVo(§§pop(),§§pop());
                     default:
                        return null;
                  }
               }
               addr110:
               if(§§pop() === §§pop())
               {
                  if(!_loc5_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr145);
               }
               else
               {
                  §§goto(addr130);
                  §§push(SIZE_BIG);
               }
               §§goto(addr132);
            }
            §§push(_loc3_);
            if(_loc4_)
            {
               §§goto(addr110);
            }
            §§goto(addr130);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         §§goto(addr145);
      }
      
      public static function improvementName(param1:ConfigImprovementDTO, param2:Boolean = false) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && param2))
         {
            if(param2)
            {
               if(_loc3_)
               {
                  §§push(ResourceManager.getInstance());
                  if(_loc3_)
                  {
                     §§push(§§pop().getString(String("rcl.improvements.name"),String("rcl.improvements.name." + param1.locaId + ".capital")));
                     if(!_loc4_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr69);
               }
               addr59:
               addr69:
               return §§pop();
               §§push(§§pop().getString(String("rcl.improvements.name"),String("rcl.improvements.name." + param1.locaId)));
            }
         }
         §§goto(addr59);
         §§push(ResourceManager.getInstance());
      }
      
      public static function improvementBackground(param1:String, param2:String = "SIZE_SMALL") : BriskDynaVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = param2;
         if(!_loc4_)
         {
            §§push(SIZE_SMALL);
            if(!_loc4_)
            {
               §§push(_loc3_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ || ImprovementLayerProxy)
                     {
                        §§push(0);
                        if(!(_loc5_ || ImprovementLayerProxy))
                        {
                           addr116:
                        }
                     }
                     addr121:
                     switch(§§pop())
                     {
                        case 0:
                           return new BriskDynaVo("gui_popups_paperPopup","hip_cardboard_small");
                        case 1:
                           return new BriskDynaVo("gui_popups_paperPopup","hip_cardboard_mini");
                        case 2:
                           return new BriskDynaVo("gui_popups_paperPopup","hip_cardboard_big");
                        default:
                           return null;
                     }
                  }
                  else
                  {
                     §§push(SIZE_MINI);
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     addr111:
                     if(§§pop() !== _loc3_)
                     {
                        §§push(3);
                     }
                     §§goto(addr121);
                  }
                  addr113:
                  §§push(2);
                  if(_loc5_)
                  {
                     §§goto(addr116);
                  }
                  §§goto(addr121);
               }
               addr86:
               if(§§pop() === §§pop())
               {
                  if(_loc4_ && Boolean(_loc3_))
                  {
                  }
                  §§goto(addr121);
               }
               else
               {
                  §§goto(addr111);
                  §§push(SIZE_BIG);
               }
               §§goto(addr113);
            }
            §§push(_loc3_);
            if(!_loc4_)
            {
               §§goto(addr86);
            }
            §§goto(addr111);
         }
         §§push(1);
         if(_loc5_ || ImprovementLayerProxy)
         {
         }
         §§goto(addr121);
      }
      
      public static function improvementQualityBadge(param1:String, param2:String = "SIZE_SMALL") : BriskDynaVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param2);
         loop0:
         while(true)
         {
            var _loc3_:* = §§pop();
            if(!_loc4_)
            {
               loop1:
               while(true)
               {
                  §§push(SIZE_MINI);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     loop2:
                     while(true)
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           while(true)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc5_)
                                 {
                                    while(true)
                                    {
                                       §§push(0);
                                       if(!(_loc4_ && ImprovementLayerProxy))
                                       {
                                          while(true)
                                          {
                                             §§goto(addr640);
                                          }
                                       }
                                       addr623:
                                       while(true)
                                       {
                                          §§goto(addr640);
                                       }
                                    }
                                 }
                                 while(true)
                                 {
                                    §§push(2);
                                    if(_loc5_ || ImprovementLayerProxy)
                                    {
                                       §§goto(addr635);
                                    }
                                    §§goto(addr640);
                                 }
                                 addr627:
                              }
                              else
                              {
                                 §§push(SIZE_SMALL);
                                 if(_loc5_ || Boolean(param2))
                                 {
                                    §§goto(addr597);
                                 }
                              }
                           }
                        }
                        addr626:
                        while(true)
                        {
                           if(§§pop() !== §§pop())
                           {
                              addr640:
                              loop8:
                              while(true)
                              {
                                 loop9:
                                 while(true)
                                 {
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(param1);
                                          if(!_loc4_)
                                          {
                                             _loc3_ = §§pop();
                                             if(_loc5_)
                                             {
                                                §§push(ServerImprovementConstants.QUALITY_COMMON);
                                                if(_loc5_ || ImprovementLayerProxy)
                                                {
                                                   §§push(_loc3_);
                                                   if(_loc5_ || Boolean(param2))
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc4_)
                                                         {
                                                            addr333:
                                                            §§push(2);
                                                            if(_loc5_)
                                                            {
                                                               addr336:
                                                               break loop8;
                                                            }
                                                            break loop9;
                                                         }
                                                         §§push(0);
                                                         if(_loc4_ && ImprovementLayerProxy)
                                                         {
                                                            addr271:
                                                            break loop8;
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(ServerImprovementConstants.QUALITY_RARE);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(_loc3_);
                                                            if(_loc4_)
                                                            {
                                                               continue loop3;
                                                            }
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!(_loc4_ && Boolean(param1)))
                                                               {
                                                                  §§push(1);
                                                                  if(_loc4_ && ImprovementLayerProxy)
                                                                  {
                                                                     break loop8;
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr538:
                                                                  §§push(3);
                                                                  if(_loc4_)
                                                                  {
                                                                     break loop9;
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ServerImprovementConstants.QUALITY_EPIC);
                                                               if(!_loc4_)
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(!(_loc4_ && Boolean(param2)))
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(!(_loc4_ && ImprovementLayerProxy))
                                                                        {
                                                                           §§push(2);
                                                                           if(!(_loc5_ || Boolean(param2)))
                                                                           {
                                                                              addr474:
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           addr268:
                                                                           §§push(0);
                                                                           if(_loc5_)
                                                                           {
                                                                              §§goto(addr271);
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                                                        if(_loc4_ && Boolean(param1))
                                                                        {
                                                                        }
                                                                        addr281:
                                                                        §§push(_loc3_);
                                                                        if(_loc5_ || Boolean(param2))
                                                                        {
                                                                        }
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(!_loc4_)
                                                                           {
                                                                              addr466:
                                                                              §§push(0);
                                                                              if(!(_loc4_ && ImprovementLayerProxy))
                                                                              {
                                                                                 §§goto(addr474);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr522:
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr538);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerImprovementConstants.QUALITY_RARE);
                                                                           if(_loc5_)
                                                                           {
                                                                              addr605:
                                                                              §§push(_loc3_);
                                                                              if(!(_loc4_ && Boolean(param2)))
                                                                              {
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(_loc4_ && Boolean(param2))
                                                                                    {
                                                                                       continue loop1;
                                                                                    }
                                                                                    §§push(1);
                                                                                    if(_loc5_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(ServerImprovementConstants.QUALITY_EPIC);
                                                                                    if(_loc4_ && Boolean(param2))
                                                                                    {
                                                                                       addr597:
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(_loc4_ && ImprovementLayerProxy)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       addr597:
                                                                                    }
                                                                                 }
                                                                              }
                                                                              while(true)
                                                                              {
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(_loc5_ || _loc3_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(SIZE_BIG);
                                                                                 }
                                                                              }
                                                                              addr605:
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  addr511:
                                                                  if(§§pop() === §§pop())
                                                                  {
                                                                     if(!(_loc5_ || ImprovementLayerProxy))
                                                                     {
                                                                        continue loop1;
                                                                     }
                                                                     §§push(2);
                                                                     if(_loc4_)
                                                                     {
                                                                        continue loop11;
                                                                     }
                                                                     §§goto(addr522);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                                                     if(!_loc5_)
                                                                     {
                                                                        continue loop2;
                                                                     }
                                                                     addr527:
                                                                     §§push(_loc3_);
                                                                     if(_loc5_ || Boolean(param2))
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc4_)
                                                                           {
                                                                              continue loop10;
                                                                           }
                                                                           §§goto(addr538);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(4);
                                                                           if(_loc5_)
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§push(_loc3_);
                                                               if(!_loc4_)
                                                               {
                                                                  §§goto(addr511);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr605);
                                                               }
                                                            }
                                                            addr548:
                                                            if(!_loc5_)
                                                            {
                                                               continue;
                                                            }
                                                            switch(§§pop())
                                                            {
                                                               case 0:
                                                                  return new BriskDynaVo("gui_popups_paperPopup","hip_badge_common_big");
                                                               case 1:
                                                                  return new BriskDynaVo("gui_popups_paperPopup","hip_badge_rare_big");
                                                               case 2:
                                                                  return new BriskDynaVo("gui_popups_paperPopup","hip_badge_epic_big");
                                                               case 3:
                                                                  return new BriskDynaVo("gui_popups_paperPopup","hip_badge_legendary_big");
                                                            }
                                                         }
                                                         §§push(_loc3_);
                                                         if(!_loc4_)
                                                         {
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(_loc4_ && ImprovementLayerProxy)
                                                               {
                                                                  addr248:
                                                                  §§push(ServerImprovementConstants.QUALITY_COMMON);
                                                                  if(_loc5_)
                                                                  {
                                                                     §§push(_loc3_);
                                                                     if(_loc5_ || _loc3_)
                                                                     {
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc5_ || _loc3_)
                                                                           {
                                                                              §§goto(addr268);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr333);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(ServerImprovementConstants.QUALITY_RARE);
                                                                           if(_loc5_ || _loc3_)
                                                                           {
                                                                           }
                                                                           addr341:
                                                                           §§push(_loc3_);
                                                                           if(!_loc4_)
                                                                           {
                                                                              if(§§pop() !== §§pop())
                                                                              {
                                                                                 §§push(4);
                                                                                 if(_loc5_ || Boolean(param1))
                                                                                 {
                                                                                    break loop8;
                                                                                 }
                                                                                 break loop9;
                                                                              }
                                                                              if(_loc5_)
                                                                              {
                                                                                 §§push(3);
                                                                                 if(!(_loc4_ && ImprovementLayerProxy))
                                                                                 {
                                                                                    break loop8;
                                                                                 }
                                                                                 §§goto(addr474);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§goto(addr538);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr548);
                                                                     }
                                                                  }
                                                                  §§goto(addr281);
                                                               }
                                                               §§goto(addr336);
                                                            }
                                                            else
                                                            {
                                                               §§push(4);
                                                               if(!_loc5_)
                                                               {
                                                                  break loop9;
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr605);
                                                      }
                                                      addr179:
                                                      if(!(_loc4_ && Boolean(param2)))
                                                      {
                                                         switch(§§pop())
                                                         {
                                                            case 0:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_common_mini");
                                                            case 1:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_rare_mini");
                                                            case 2:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_epic_mini");
                                                            case 3:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_legendary_mini");
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr375:
                                                         switch(§§pop())
                                                         {
                                                            case 0:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_common_small");
                                                            case 1:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_rare_small");
                                                            case 2:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_epic_small");
                                                            case 3:
                                                               return new BriskDynaVo("gui_popups_paperPopup","hip_badge_legendary_small");
                                                         }
                                                      }
                                                   }
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc4_)
                                                      {
                                                         §§push(1);
                                                         if(_loc5_ || ImprovementLayerProxy)
                                                         {
                                                            break loop8;
                                                         }
                                                         §§goto(addr522);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr538);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerImprovementConstants.QUALITY_EPIC);
                                                      if(!(_loc5_ || Boolean(param1)))
                                                      {
                                                         addr460:
                                                         §§push(_loc3_);
                                                         if(_loc5_)
                                                         {
                                                            §§goto(addr281);
                                                         }
                                                      }
                                                      §§goto(addr605);
                                                   }
                                                   §§goto(addr548);
                                                }
                                                §§push(_loc3_);
                                                if(_loc4_ && ImprovementLayerProxy)
                                                {
                                                   continue loop3;
                                                }
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc5_ || Boolean(param2))
                                                   {
                                                      §§goto(addr333);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr466);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                                   if(_loc5_)
                                                   {
                                                      §§goto(addr341);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr597);
                                                   }
                                                }
                                                §§goto(addr548);
                                             }
                                             §§push(3);
                                          }
                                          continue loop0;
                                          if(_loc5_ || _loc3_)
                                          {
                                             §§goto(addr179);
                                          }
                                          else
                                          {
                                             §§goto(addr336);
                                          }
                                       case 1:
                                          §§push(param1);
                                          if(!(_loc4_ && Boolean(param2)))
                                          {
                                             _loc3_ = §§pop();
                                             if(_loc5_ || ImprovementLayerProxy)
                                             {
                                                §§goto(addr248);
                                             }
                                             §§goto(addr268);
                                          }
                                          continue loop0;
                                       case 2:
                                          §§push(param1);
                                          if(_loc4_ && ImprovementLayerProxy)
                                          {
                                             continue loop0;
                                          }
                                          _loc3_ = §§pop();
                                          if(_loc5_ || Boolean(param2))
                                          {
                                             §§push(ServerImprovementConstants.QUALITY_COMMON);
                                             if(!(_loc4_ && Boolean(param1)))
                                             {
                                                §§goto(addr460);
                                             }
                                             §§goto(addr527);
                                          }
                                    }
                                    §§goto(addr642);
                                 }
                                 addr635:
                                 while(true)
                                 {
                                    continue loop8;
                                 }
                              }
                              if(_loc5_ || Boolean(param2))
                              {
                                 §§goto(addr375);
                              }
                              else
                              {
                                 §§goto(addr551);
                              }
                              §§push(3);
                           }
                           §§goto(addr627);
                        }
                     }
                  }
                  while(true)
                  {
                     §§goto(addr626);
                  }
               }
            }
            while(true)
            {
               §§push(1);
               if(_loc5_)
               {
                  §§goto(addr623);
               }
               §§goto(addr640);
            }
         }
      }
      
      public function get improvementInventoryViewVo() : ImprovementInventoryViewVo
      {
         return new ImprovementInventoryViewVo(this.playerGoodStockProxy.currentImprovementStock());
      }
      
      public function getResidentialImprovementViewVo(param1:ResidentialFieldObjectVo) : ResidentialImprovementViewVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ResidentialImprovementViewVo = new ResidentialImprovementViewVo();
         if(!_loc3_)
         {
            _loc2_.residentialVo = param1;
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr60);
         }
         _loc2_.inventoryData = this.improvementInventoryViewVo;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            _loc2_.slotData = this.getSlotData(param1);
         }
         addr60:
         return _loc2_;
      }
      
      public function getImprovementMiniLayerVo(param1:ImprovementVo, param2:Number, param3:Number) : ImprovementMiniLayerVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:ImprovementMiniLayerVo = new ImprovementMiniLayerVo();
         _loc4_.improvementVo = param1;
         if(!(_loc6_ && Boolean(this)))
         {
            _loc4_.slotId = param2;
            if(_loc5_)
            {
            }
            §§goto(addr51);
         }
         _loc4_.buildingId = param3;
         if(!_loc6_)
         {
            §§goto(addr51);
         }
         addr51:
         _loc4_.realCurrency = this.resourceProxy.realCurrency;
         if(!_loc6_)
         {
            _loc4_.currentTime = this.timerProxy.currentTimeStamp;
         }
         return _loc4_;
      }
      
      public function getImprovementReplacementMiniLayerVo(param1:ImprovementMiniLayerVo, param2:ImprovementVo, param3:String = " ") : ImprovementReplacementMiniLayerVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(param3)))
         {
            §§push(param3);
            if(!_loc6_)
            {
               if(§§pop() == " ")
               {
                  if(!_loc6_)
                  {
                     §§push(ImprovementReplacementMiniLayerVo.STATE_REPLACE);
                     if(!_loc6_)
                     {
                        §§push(§§pop());
                     }
                  }
               }
            }
            param3 = §§pop();
         }
         var _loc4_:ImprovementReplacementMiniLayerVo = new ImprovementReplacementMiniLayerVo(param1);
         _loc4_.state = param3;
         if(!(_loc6_ && Boolean(param1)))
         {
            _loc4_.newImprovement = param2;
            if(_loc5_ || Boolean(param1))
            {
               _loc4_.realCurrency = this.resourceProxy.realCurrency;
               if(_loc5_)
               {
                  _loc4_.currentTime = this.timerProxy.currentTimeStamp;
               }
            }
         }
         return _loc4_;
      }
      
      private function getSlotData(param1:ResidentialFieldObjectVo) : Vector.<ImprovementSlotComponentVo>
      {
         var _loc18_:Boolean = true;
         var _loc19_:Boolean = false;
         var _loc5_:ImprovementSlotComponentVo = null;
         var _loc7_:ImprovementVo = null;
         var _loc8_:ConfigPlayfieldItemImprovementSlotDTO = null;
         var _loc9_:* = false;
         var _loc10_:* = 0;
         var _loc11_:ImprovementSlotComponentVo = null;
         var _loc12_:ImprovementSlotComponentVo = null;
         var _loc13_:ConfigPlayfieldItemImprovementSlotDTO = null;
         var _loc2_:Vector.<ConfigPlayfieldItemDTO> = this.configProxy.getAllLevelConfigs(param1.configPlayfieldItemVo.id);
         var _loc3_:Vector.<ImprovementSlotComponentVo> = new Vector.<ImprovementSlotComponentVo>();
         var _loc4_:uint = _loc2_[_loc2_.length - 1].improvementSlots.length;
         var _loc6_:int = 0;
         while(true)
         {
            §§push(_loc6_);
            if(!_loc18_)
            {
               break;
            }
            if(§§pop() >= _loc4_)
            {
               if(!(_loc19_ && Boolean(_loc3_)))
               {
                  §§push(0);
                  if(!_loc19_)
                  {
                     break;
                  }
                  addr307:
                  _loc10_ = §§pop();
                  if(!_loc19_)
                  {
                     addr311:
                     var _loc14_:* = 0;
                     addr310:
                     if(!(_loc19_ && Boolean(this)))
                     {
                        addr319:
                        var _loc15_:* = _loc3_;
                        loop3:
                        while(true)
                        {
                           §§push(§§hasnext(_loc15_,_loc14_));
                           addr441:
                           loop7:
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 break loop3;
                              }
                              _loc11_ = §§nextvalue(_loc14_,_loc15_);
                              if(_loc11_.currentState != ImprovementSlotComponent.STATE_SLOT_LOCKED)
                              {
                                 continue;
                              }
                              if(_loc19_)
                              {
                                 continue;
                              }
                              loop4:
                              while(true)
                              {
                                 §§push(_loc10_);
                                 while(true)
                                 {
                                    if(§§pop() >= _loc2_.length)
                                    {
                                       continue loop7;
                                    }
                                    §§push(0);
                                    if(!(_loc18_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                    for each(_loc13_ in _loc2_[_loc10_].improvementSlots)
                                    {
                                       if(_loc13_.id != _loc11_.configSlot.id)
                                       {
                                          continue;
                                       }
                                       if(_loc18_)
                                       {
                                          _loc11_.unlockLevel = _loc10_ + 1;
                                          if(_loc19_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr382:
                                          break;
                                       }
                                       _loc9_ = true;
                                       §§goto(addr382);
                                    }
                                    if(_loc19_ && Boolean(_loc2_))
                                    {
                                       continue loop4;
                                    }
                                    §§push(_loc9_);
                                    if(_loc18_ || Boolean(this))
                                    {
                                       if(§§pop())
                                       {
                                          addr434:
                                          if(!(_loc19_ && Boolean(this)))
                                          {
                                             §§push(false);
                                          }
                                          continue loop7;
                                       }
                                       _loc10_++;
                                       continue loop4;
                                    }
                                    _loc9_ = §§pop();
                                    if(!(_loc19_ && Boolean(_loc3_)))
                                    {
                                       _loc10_++;
                                       if(_loc19_ && Boolean(this))
                                       {
                                          continue loop4;
                                       }
                                    }
                                    §§goto(addr434);
                                 }
                                 continue loop7;
                              }
                              continue loop3;
                           }
                        }
                        addr442:
                     }
                  }
               }
               return _loc3_;
            }
            _loc5_ = new ImprovementSlotComponentVo();
            _loc5_.configSlot = _loc2_[_loc2_.length - 1].improvementSlots[_loc6_];
            if(!_loc19_)
            {
               _loc5_.currentState = ImprovementSlotComponent.STATE_SLOT_LOCKED;
               if(!_loc18_)
               {
                  continue;
               }
            }
            _loc3_.push(_loc5_);
            if(!_loc19_)
            {
               _loc6_++;
            }
         }
         _loc14_ = §§pop();
         if(_loc18_)
         {
            _loc15_ = param1.currentImprovements;
            while(true)
            {
               §§push(§§hasnext(_loc15_,_loc14_));
               if(_loc18_)
               {
                  if(§§pop())
                  {
                     _loc7_ = §§nextvalue(_loc14_,_loc15_);
                     if(!_loc19_)
                     {
                        var _loc16_:int = 0;
                        if(!_loc19_)
                        {
                           for each(_loc12_ in _loc3_)
                           {
                              if(!(_loc19_ && Boolean(_loc2_)))
                              {
                                 if(_loc7_.currentSlotId != _loc12_.configSlot.id)
                                 {
                                    continue;
                                 }
                                 if(!(_loc19_ && Boolean(param1)))
                                 {
                                    _loc12_.improvementVo = _loc7_;
                                    if(_loc18_)
                                    {
                                    }
                                 }
                                 _loc12_.currentState = this.getCurrentImprovementState(_loc7_);
                                 if(_loc19_ && Boolean(_loc2_))
                                 {
                                    continue;
                                 }
                              }
                              _loc12_.currentTime = this.timerProxy.currentTimeStamp;
                           }
                        }
                     }
                     continue;
                  }
                  if(!(_loc19_ && Boolean(_loc2_)))
                  {
                     if(_loc18_ || Boolean(this))
                     {
                     }
                     addr290:
                     if(!(_loc19_ && Boolean(param1)))
                     {
                        §§push(int(_loc2_.indexOf(param1.configPlayfieldItemVo) + 1));
                        if(!_loc19_)
                        {
                           §§goto(addr307);
                        }
                        §§goto(addr311);
                     }
                     §§goto(addr310);
                  }
                  §§goto(addr442);
               }
               break;
            }
            §§goto(addr441);
         }
         if(!_loc19_)
         {
            §§push(0);
            if(_loc18_)
            {
               _loc14_ = §§pop();
               if(!_loc19_)
               {
                  _loc15_ = param1.freeImprovementSlots;
                  while(true)
                  {
                     §§push(§§hasnext(_loc15_,_loc14_));
                     if(_loc18_ || Boolean(param1))
                     {
                        if(§§pop())
                        {
                           _loc8_ = §§nextvalue(_loc14_,_loc15_);
                           if(!_loc19_)
                           {
                              _loc16_ = 0;
                              if(!(_loc19_ && Boolean(_loc3_)))
                              {
                                 for each(_loc12_ in _loc3_)
                                 {
                                    if(_loc18_ || Boolean(this))
                                    {
                                       if(_loc8_.id != _loc12_.configSlot.id)
                                       {
                                          continue;
                                       }
                                       if(!_loc18_)
                                       {
                                          continue;
                                       }
                                    }
                                    _loc12_.currentState = ImprovementSlotComponent.STATE_SLOT_FREE;
                                 }
                              }
                           }
                           continue;
                        }
                        if(_loc18_)
                        {
                           if(!(_loc19_ && Boolean(this)))
                           {
                              §§goto(addr290);
                           }
                           §§goto(addr311);
                        }
                        §§goto(addr442);
                     }
                     §§goto(addr441);
                  }
               }
               §§goto(addr319);
            }
         }
         §§goto(addr311);
      }
      
      private function getCurrentImprovementState(param1:ImprovementVo) : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1.expirationTime);
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop() <= this.timerProxy.currentTimeStamp);
               if(_loc3_ || Boolean(param1))
               {
                  addr75:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(param1.config.lifetime);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(ImprovementSlotComponent.STATE_SLOT_EXPIRED);
                        if(_loc3_ || Boolean(this))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr90);
                  }
               }
               addr74:
               §§goto(addr75);
               §§push(!§§pop());
            }
            §§push(§§pop() == -1);
            if(_loc3_ || _loc2_)
            {
               §§goto(addr74);
            }
            §§goto(addr75);
         }
         addr90:
         ImprovementSlotComponent.STATE_SLOT_ACTIVE;
         return §§pop();
      }
      
      private function get playerGoodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._pGSP);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               addr43:
               §§push(this._pGSP);
            }
            return §§pop();
         }
         this._pGSP = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         §§goto(addr43);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._gCP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               addr49:
               §§push(this._gCP);
            }
            return §§pop();
         }
         this._gCP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr49);
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._timP);
            if(!(_loc2_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               addr48:
               §§push(this._timP);
            }
            return §§pop();
         }
         this._timP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§goto(addr48);
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._pResP);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this._pResP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._pResP;
         return §§pop();
      }
   }
}

