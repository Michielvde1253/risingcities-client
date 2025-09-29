package net.bigpoint.cityrama.controller
{
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.model.server.vo.LoadingItemVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GameConfigNewCommand extends SimpleCommand
   {
      public function GameConfigNewCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc15_:Boolean = true;
         var _loc16_:Boolean = false;
         var _loc7_:* = null;
         var _loc8_:* = null;
         var _loc9_:LoadingItemVo = null;
         var _loc10_:CvTagProxy = null;
         var _loc11_:* = null;
         var _loc12_:* = null;
         var _loc2_:GameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         var _loc3_:FilePreloadServiceProxy = FilePreloadServiceProxy(facade.retrieveProxy(FilePreloadServiceProxy.NAME));
         var _loc4_:FileRuntimeLoadServiceProxy = FileRuntimeLoadServiceProxy(facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME));
         var _loc5_:FlashVarsProxy = FlashVarsProxy(facade.retrieveProxy(FlashVarsProxy.NAME));
         var _loc6_:Vector.<LoadingItemVo> = _loc2_.getSwfLoadingList();
         if(_loc15_)
         {
            §§push("<LoaderMax maxConnections=\"2\" load=\"false\">");
            if(_loc15_)
            {
               _loc7_ = §§pop();
               if(!(_loc16_ && Boolean(_loc2_)))
               {
                  §§push("<LoaderMax maxConnections=\"2\" load=\"true\">");
               }
            }
            _loc8_ = §§pop();
         }
         for each(_loc9_ in _loc6_)
         {
            §§push(_loc9_.path);
            if(_loc15_ || Boolean(param1))
            {
               §§push(".png");
               if(!(_loc16_ && Boolean(_loc2_)))
               {
                  if(§§pop().indexOf(§§pop()) == -1)
                  {
                     if(!(_loc16_ && Boolean(_loc3_)))
                     {
                        addr329:
                        §§push(_loc9_.preload);
                        if(!_loc16_)
                        {
                           §§push(false);
                           if(!_loc16_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!(_loc16_ && Boolean(param1)))
                                 {
                                    §§push(_loc7_);
                                    if(_loc15_)
                                    {
                                       §§push("<SWFLoader noCache=\"false\" name=\"");
                                       if(!_loc16_)
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc16_)
                                          {
                                             §§push(_loc9_.name);
                                             if(!_loc16_)
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc16_ && Boolean(param1)))
                                                {
                                                   addr443:
                                                   §§push("\" url=\"");
                                                   if(!(_loc16_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc15_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      addr473:
                                                      §§push(§§pop() + "\" />");
                                                   }
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc16_)
                                                   {
                                                      addr446:
                                                      §§push(_loc5_.path);
                                                      if(_loc15_ || Boolean(this))
                                                      {
                                                         addr455:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc15_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                      addr465:
                                                      §§push(§§pop() + §§pop());
                                                      if(!(_loc16_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr473);
                                                      }
                                                   }
                                                   §§goto(addr465);
                                                   §§push(_loc9_.path);
                                                }
                                                §§push(_loc5_.path);
                                                if(_loc15_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc16_)
                                                   {
                                                      §§push(_loc9_.path);
                                                      if(!(_loc16_ && Boolean(_loc3_)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(!(_loc16_ && Boolean(_loc2_)))
                                                         {
                                                            §§push("\" />");
                                                            if(!_loc16_)
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc15_ || Boolean(_loc3_))
                                                               {
                                                                  _loc7_ = §§pop();
                                                                  if(_loc16_ && Boolean(param1))
                                                                  {
                                                                     addr332:
                                                                     §§push(_loc7_);
                                                                     if(_loc16_)
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               addr364:
                                                               §§push(_loc5_.path);
                                                               if(_loc15_ || Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr455);
                                                            }
                                                            addr406:
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc16_ && Boolean(_loc3_)))
                                                            {
                                                               _loc7_ = §§pop();
                                                               if(!(_loc15_ || Boolean(_loc2_)))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr428:
                                                               §§push(_loc9_.name);
                                                               if(!(_loc16_ && Boolean(_loc2_)))
                                                               {
                                                                  addr437:
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!_loc16_)
                                                                  {
                                                                     §§push("\" url=\"");
                                                                     if(!_loc16_)
                                                                     {
                                                                        §§goto(addr443);
                                                                     }
                                                                     §§goto(addr473);
                                                                  }
                                                               }
                                                               §§goto(addr455);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr281:
                                                            §§push(_loc5_.path);
                                                            if(_loc15_ || Boolean(param1))
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc15_)
                                                               {
                                                                  §§push(_loc9_.path);
                                                                  if(_loc15_ || Boolean(this))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr428);
                                                            }
                                                         }
                                                         addr381:
                                                         §§push(_loc9_.path);
                                                         if(_loc15_ || Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr437);
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      if(!_loc16_)
                                                      {
                                                         §§push("\" />");
                                                         if(_loc15_ || Boolean(_loc2_))
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc15_ || Boolean(_loc2_))
                                                            {
                                                               _loc8_ = §§pop();
                                                               if(_loc15_)
                                                               {
                                                                  addr325:
                                                                  continue;
                                                               }
                                                               §§goto(addr332);
                                                            }
                                                            §§goto(addr364);
                                                         }
                                                         §§goto(addr443);
                                                      }
                                                      §§goto(addr381);
                                                   }
                                                   §§goto(addr446);
                                                }
                                                §§push(§§pop() + §§pop());
                                                if(_loc15_ || Boolean(_loc3_))
                                                {
                                                   addr398:
                                                   §§push("\" />");
                                                   if(!(_loc16_ && Boolean(this)))
                                                   {
                                                      §§goto(addr406);
                                                   }
                                                }
                                                §§goto(addr473);
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc16_ && Boolean(this)))
                                             {
                                                §§goto(addr381);
                                             }
                                             §§goto(addr428);
                                          }
                                          addr475:
                                          _loc8_ = §§pop();
                                          continue;
                                       }
                                       addr343:
                                       §§push(§§pop() + §§pop());
                                       if(!_loc16_)
                                       {
                                          §§push(_loc9_.name);
                                          if(_loc15_)
                                          {
                                             addr350:
                                             §§push(§§pop() + §§pop());
                                             if(!_loc16_)
                                             {
                                                addr353:
                                                §§push("\" url=\"");
                                                if(!(_loc16_ && Boolean(_loc2_)))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc16_)
                                                   {
                                                      §§goto(addr364);
                                                   }
                                                }
                                                §§goto(addr473);
                                             }
                                             §§goto(addr475);
                                          }
                                          §§goto(addr437);
                                       }
                                       §§goto(addr473);
                                    }
                                    else
                                    {
                                       addr242:
                                       §§push("<SWFLoader noCache=\"false\" name=\"");
                                       if(_loc15_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(_loc15_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc9_.name);
                                             if(!(_loc16_ && Boolean(param1)))
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(_loc15_)
                                                {
                                                   §§push("\" url=\"");
                                                   if(!_loc16_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc15_ || Boolean(param1))
                                                      {
                                                         §§goto(addr281);
                                                      }
                                                      §§goto(addr353);
                                                   }
                                                   §§goto(addr406);
                                                }
                                             }
                                             §§goto(addr350);
                                          }
                                          §§goto(addr398);
                                       }
                                    }
                                 }
                                 §§goto(addr325);
                              }
                              else
                              {
                                 §§push(_loc9_.path);
                                 if(_loc15_)
                                 {
                                 }
                              }
                              addr335:
                              §§push("<ImageLoader noCache=\"false\" name=\"");
                              if(!(_loc16_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr343);
                              }
                              §§goto(addr473);
                           }
                           addr424:
                           §§push("<ImageLoader noCache=\"false\" name=\"");
                        }
                        if(§§pop() == §§pop())
                        {
                           if(!_loc15_)
                           {
                              continue;
                           }
                           §§goto(addr332);
                        }
                        else
                        {
                           §§push(_loc8_);
                        }
                        §§goto(addr424);
                     }
                     continue;
                  }
                  §§push(_loc9_.preload);
                  §§goto(addr329);
                  §§push(false);
               }
               §§push(§§pop() + §§pop());
               if(_loc15_)
               {
                  §§goto(addr428);
               }
               §§goto(addr473);
            }
            §§push("8000.swf");
            if(_loc15_ || Boolean(_loc2_))
            {
               if(§§pop().indexOf(§§pop()) == -1)
               {
                  if(!(_loc16_ && Boolean(_loc3_)))
                  {
                     §§push(_loc8_);
                     if(_loc15_)
                     {
                        §§goto(addr242);
                     }
                     §§goto(addr335);
                  }
                  §§goto(addr332);
               }
               §§goto(addr325);
            }
            §§goto(addr343);
         }
         _loc10_ = facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
         if(_loc15_)
         {
            §§push(_loc7_);
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               §§push("<SWFLoader noCache=\"false\" name=\"ResidentialBase\" url=\"");
               if(_loc15_)
               {
                  §§push(§§pop() + §§pop());
                  if(_loc15_)
                  {
                     §§push(_loc5_.path);
                     if(_loc15_ || Boolean(_loc3_))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc16_ && Boolean(param1))
                        {
                        }
                        addr957:
                        §§push(_loc5_.path);
                        if(_loc15_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              addr969:
                              §§push(_loc10_.getCvTagPath("swf/playfield/Bridge_assets.swf"));
                              if(!_loc16_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc15_)
                                 {
                                    §§push("\" />");
                                    if(!(_loc16_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc15_)
                                       {
                                          addr988:
                                          §§push(§§pop());
                                          if(_loc15_)
                                          {
                                             addr991:
                                             _loc7_ = §§pop();
                                             if(!(_loc16_ && Boolean(_loc3_)))
                                             {
                                                addr1080:
                                                §§push("<SWFLoader noCache=\"false\" name=\"playfieldSwitchFieldObjects\" url=\"");
                                                if(_loc15_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc15_)
                                                   {
                                                      addr1005:
                                                      §§push(_loc5_.path);
                                                      if(!_loc16_)
                                                      {
                                                         addr1009:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc16_)
                                                         {
                                                         }
                                                         addr1111:
                                                         §§push(_loc10_.getCvTagPath("swf/boulder/boulder.swf"));
                                                         if(!_loc16_)
                                                         {
                                                            addr1116:
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc15_)
                                                            {
                                                               addr1119:
                                                               §§push("\" />");
                                                               if(!_loc16_)
                                                               {
                                                                  addr1122:
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc15_ || Boolean(_loc3_))
                                                                  {
                                                                     addr1130:
                                                                     _loc12_ = §§pop();
                                                                     if(_loc15_)
                                                                     {
                                                                        §§push(_loc7_);
                                                                        if(_loc15_ || Boolean(this))
                                                                        {
                                                                           §§push(_loc12_);
                                                                           if(!_loc16_)
                                                                           {
                                                                              §§push(§§pop() + §§pop());
                                                                              if(_loc15_ || Boolean(this))
                                                                              {
                                                                                 addr1179:
                                                                                 §§push(§§pop());
                                                                                 if(_loc15_ || Boolean(param1))
                                                                                 {
                                                                                    _loc7_ = §§pop();
                                                                                    if(_loc15_)
                                                                                    {
                                                                                    }
                                                                                    addr1293:
                                                                                    §§push(§§pop() + "</LoaderMax>");
                                                                                 }
                                                                                 _loc7_ = §§pop();
                                                                                 if(!_loc16_)
                                                                                 {
                                                                                    addr1182:
                                                                                    §§push(EventAssetPackageLoaderFactory.getLoaderXML(_loc5_.path,_loc10_));
                                                                                 }
                                                                                 §§goto(addr1293);
                                                                              }
                                                                              §§push(_loc11_);
                                                                              if(!_loc16_)
                                                                              {
                                                                                 §§push(§§pop() + §§pop());
                                                                                 if(_loc16_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1182);
                                                                              }
                                                                           }
                                                                           addr1187:
                                                                           §§push(§§pop() + §§pop());
                                                                           if(!_loc16_)
                                                                           {
                                                                              _loc7_ = §§pop();
                                                                              if(_loc15_)
                                                                              {
                                                                              }
                                                                              addr1306:
                                                                              _loc3_.load();
                                                                              if(_loc15_)
                                                                              {
                                                                                 addr1310:
                                                                                 _loc4_.service.addLoaderByXML(new XML(_loc7_));
                                                                              }
                                                                           }
                                                                           §§goto(addr1293);
                                                                        }
                                                                     }
                                                                     addr1194:
                                                                     §§push(_loc8_);
                                                                     if(_loc15_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push("<DataLoader noCache=\"false\" name=\"iconOffsetXML\" url=\"");
                                                                        if(_loc15_ || Boolean(param1))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr1293);
                                                                  }
                                                               }
                                                            }
                                                            addr1252:
                                                            §§push(§§pop());
                                                            if(_loc15_ || Boolean(_loc3_))
                                                            {
                                                               addr1260:
                                                               _loc8_ = §§pop();
                                                               if(_loc15_ || Boolean(this))
                                                               {
                                                               }
                                                               addr1277:
                                                               _loc8_ = §§pop();
                                                               if(!(_loc16_ && Boolean(_loc2_)))
                                                               {
                                                                  §§goto(addr1293);
                                                                  §§push(_loc7_);
                                                               }
                                                               _loc3_.service.addLoaderByXML(new XML(_loc8_));
                                                               if(_loc15_)
                                                               {
                                                                  §§goto(addr1306);
                                                               }
                                                               §§goto(addr1310);
                                                            }
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc16_ && Boolean(this)))
                                                            {
                                                               §§goto(addr1277);
                                                            }
                                                         }
                                                      }
                                                   }
                                                   addr1218:
                                                   §§push(_loc5_.path);
                                                   if(!_loc16_)
                                                   {
                                                      addr1222:
                                                      §§push(§§pop() + §§pop());
                                                      if(!(_loc16_ && Boolean(_loc3_)))
                                                      {
                                                         addr1230:
                                                         §§push(_loc10_.getCvTagPath("xml/iconOffset.xml"));
                                                      }
                                                   }
                                                }
                                                §§push(§§pop() + §§pop());
                                                if(_loc15_)
                                                {
                                                   addr1083:
                                                   _loc11_ = §§pop();
                                                   if(!(_loc16_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("<SWFLoader noCache=\"false\" name=\"PlayfieldBoulders\" url=\"");
                                                      if(!(_loc16_ && Boolean(this)))
                                                      {
                                                         addr1099:
                                                         §§push(_loc5_.path);
                                                         if(_loc15_ || Boolean(param1))
                                                         {
                                                            addr1108:
                                                            §§push(§§pop() + §§pop());
                                                            if(!_loc16_)
                                                            {
                                                               §§goto(addr1111);
                                                            }
                                                            §§goto(addr1277);
                                                         }
                                                         §§goto(addr1222);
                                                      }
                                                   }
                                                   §§goto(addr1194);
                                                }
                                                §§goto(addr1230);
                                             }
                                             §§push(_loc10_.getCvTagPath("swf/playfield/playfieldSwitchFieldObjects.swf"));
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                                addr1022:
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc16_ && Boolean(_loc2_)))
                                                {
                                                   addr1030:
                                                   §§push("\" />");
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   §§goto(addr1122);
                                                }
                                                §§goto(addr1252);
                                             }
                                             §§goto(addr1116);
                                          }
                                          addr1033:
                                          §§push(§§pop() + §§pop());
                                          if(!(_loc16_ && Boolean(this)))
                                          {
                                             _loc7_ = §§pop();
                                             if(!(_loc16_ && Boolean(_loc2_)))
                                             {
                                                §§push("<SWFLoader noCache=\"false\" name=\"PlayfieldExpansions\" url=\"");
                                                if(_loc15_)
                                                {
                                                   §§push(_loc5_.path);
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   §§goto(addr1222);
                                                }
                                                §§goto(addr1111);
                                             }
                                             §§goto(addr1310);
                                          }
                                          §§goto(addr1218);
                                       }
                                       addr1059:
                                       §§push(_loc10_.getCvTagPath("swf/expansion/expansions.swf"));
                                       if(_loc16_ && Boolean(_loc3_))
                                       {
                                       }
                                       §§goto(addr1116);
                                    }
                                    addr1249:
                                    §§push(§§pop() + §§pop());
                                    if(_loc15_)
                                    {
                                       §§goto(addr1116);
                                    }
                                 }
                                 addr1295:
                                 _loc7_ = §§pop();
                                 if(!_loc16_)
                                 {
                                    §§goto(addr1277);
                                 }
                                 §§goto(addr1310);
                              }
                              addr1233:
                              §§push(§§pop() + §§pop());
                              if(!(_loc16_ && Boolean(this)))
                              {
                                 addr1241:
                                 §§push("\"/>");
                                 if(_loc15_ || Boolean(_loc3_))
                                 {
                                    §§goto(addr1249);
                                 }
                                 §§goto(addr1260);
                              }
                              §§goto(addr1295);
                           }
                           addr1268:
                           §§goto(addr1116);
                           §§push("</LoaderMax>");
                        }
                        §§push(§§pop() + §§pop());
                        if(!(_loc16_ && Boolean(_loc2_)))
                        {
                           §§push("\" />");
                           if(_loc15_)
                           {
                              §§goto(addr1080);
                           }
                           §§goto(addr1122);
                        }
                        §§goto(addr1295);
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc15_)
                     {
                        §§goto(addr1059);
                     }
                     §§goto(addr1268);
                  }
                  §§push(_loc10_.getCvTagPath("swf/playfield/basements/residentialBase.swf"));
                  if(_loc15_ || Boolean(param1))
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc16_ && Boolean(_loc2_)))
                     {
                        §§push("\" />");
                        if(!(_loc16_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop() + §§pop());
                           if(!_loc16_)
                           {
                              §§push(§§pop());
                              if(!_loc16_)
                              {
                                 _loc7_ = §§pop();
                                 if(_loc15_ || Boolean(_loc2_))
                                 {
                                    §§push("<SWFLoader noCache=\"false\" name=\"ShopBase\" url=\"");
                                    if(!(_loc16_ && Boolean(param1)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc16_)
                                       {
                                          §§push(_loc5_.path);
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc15_ || Boolean(_loc2_))
                                             {
                                             }
                                             addr876:
                                             §§push("\" />");
                                             if(_loc15_)
                                             {
                                                addr879:
                                                §§push(§§pop() + §§pop());
                                                if(_loc15_)
                                                {
                                                   addr882:
                                                   §§push(§§pop());
                                                   if(_loc15_)
                                                   {
                                                      addr885:
                                                      _loc7_ = §§pop();
                                                      if(_loc15_)
                                                      {
                                                         addr888:
                                                         §§push("<SWFLoader noCache=\"false\" name=\"ConstructionSite\" url=\"");
                                                         if(!(_loc16_ && Boolean(_loc2_)))
                                                         {
                                                            addr896:
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc15_ || Boolean(param1))
                                                            {
                                                               §§push(_loc5_.path);
                                                               if(_loc15_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(_loc15_)
                                                                  {
                                                                     §§push(_loc10_.getCvTagPath("swf/playfield/constructionsites.swf"));
                                                                     if(!_loc16_)
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc15_)
                                                                        {
                                                                           §§push("\" />");
                                                                           if(!(_loc16_ && Boolean(_loc2_)))
                                                                           {
                                                                              §§push(§§pop() + §§pop());
                                                                              if(!_loc16_)
                                                                              {
                                                                                 addr930:
                                                                                 §§push(§§pop());
                                                                                 if(_loc15_ || Boolean(param1))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§goto(addr1260);
                                                                           }
                                                                           addr938:
                                                                           _loc7_ = §§pop();
                                                                           if(!(_loc16_ && Boolean(this)))
                                                                           {
                                                                              addr946:
                                                                              §§push("<SWFLoader noCache=\"false\" name=\"Bridge_assets\" url=\"");
                                                                              if(_loc15_)
                                                                              {
                                                                                 addr949:
                                                                                 §§push(§§pop() + §§pop());
                                                                                 if(_loc16_ && Boolean(this))
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1130);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr1295);
                                                                     }
                                                                     §§goto(addr1022);
                                                                  }
                                                                  §§goto(addr1083);
                                                               }
                                                               §§goto(addr1222);
                                                            }
                                                            §§goto(addr1241);
                                                         }
                                                         §§goto(addr1080);
                                                      }
                                                   }
                                                   §§goto(addr1116);
                                                }
                                                §§goto(addr957);
                                             }
                                             §§goto(addr991);
                                          }
                                          §§goto(addr1233);
                                       }
                                       §§goto(addr969);
                                    }
                                    §§goto(addr1033);
                                 }
                                 §§goto(addr1111);
                              }
                              addr775:
                              §§push(§§pop() + §§pop());
                              if(_loc15_ || Boolean(param1))
                              {
                                 §§push(_loc5_.path);
                                 if(_loc15_ || Boolean(this))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc16_ && Boolean(_loc2_)))
                                    {
                                       addr800:
                                       §§push(_loc10_.getCvTagPath("swf/playfield/basements/decorationBase.swf"));
                                       if(_loc15_)
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(!_loc16_)
                                          {
                                             addr808:
                                             §§push("\" />");
                                             if(_loc15_ || Boolean(_loc3_))
                                             {
                                                addr816:
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc16_ && Boolean(this)))
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc16_ && Boolean(this)))
                                                   {
                                                      _loc7_ = §§pop();
                                                      if(_loc15_)
                                                      {
                                                         §§push("<SWFLoader noCache=\"false\" name=\"SpecialBase\" url=\"");
                                                         if(_loc15_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc16_ && Boolean(param1)))
                                                            {
                                                               addr846:
                                                               §§push(_loc5_.path);
                                                               if(_loc15_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!(_loc16_ && Boolean(this)))
                                                                  {
                                                                     §§push(_loc10_.getCvTagPath("swf/playfield/basements/specialBase.swf"));
                                                                     if(_loc16_)
                                                                     {
                                                                     }
                                                                     §§goto(addr1009);
                                                                  }
                                                                  §§goto(addr1260);
                                                               }
                                                               §§goto(addr1022);
                                                            }
                                                            §§goto(addr1080);
                                                         }
                                                         §§goto(addr885);
                                                      }
                                                   }
                                                   §§goto(addr1249);
                                                }
                                                §§goto(addr930);
                                             }
                                             §§goto(addr1033);
                                          }
                                          §§goto(addr882);
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc15_ || Boolean(this))
                                       {
                                          §§goto(addr876);
                                       }
                                       §§goto(addr1005);
                                    }
                                    §§goto(addr946);
                                 }
                                 §§goto(addr1108);
                              }
                              §§goto(addr1099);
                           }
                           §§push(_loc10_.getCvTagPath("swf/playfield/basements/shopBase.swf"));
                           if(_loc15_)
                           {
                           }
                           addr669:
                           §§push(§§pop() + §§pop());
                           if(_loc15_ || Boolean(param1))
                           {
                              §§push("\" />");
                              if(_loc15_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!(_loc16_ && Boolean(this)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc16_ && Boolean(_loc3_)))
                                    {
                                       _loc7_ = §§pop();
                                       if(!(_loc16_ && Boolean(param1)))
                                       {
                                          §§push("<SWFLoader noCache=\"false\" name=\"ProductionBase\" url=\"");
                                          if(_loc16_)
                                          {
                                          }
                                          §§goto(addr885);
                                       }
                                       §§goto(addr1116);
                                    }
                                    §§goto(addr816);
                                 }
                                 §§goto(addr1005);
                              }
                              §§push(§§pop() + §§pop());
                              if(!_loc16_)
                              {
                                 §§push(_loc5_.path);
                                 if(!(_loc16_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc16_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc10_.getCvTagPath("swf/playfield/basements/productionBase.swf"));
                                       if(_loc15_ || Boolean(this))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(_loc15_)
                                          {
                                             §§push("\" />");
                                             if(!(_loc16_ && Boolean(_loc2_)))
                                             {
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc16_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc15_)
                                                   {
                                                      _loc7_ = §§pop();
                                                      if(_loc15_ || Boolean(this))
                                                      {
                                                      }
                                                      §§goto(addr800);
                                                   }
                                                   §§goto(addr896);
                                                }
                                                §§goto(addr808);
                                             }
                                             §§goto(addr949);
                                          }
                                          §§goto(addr946);
                                       }
                                       §§goto(addr1116);
                                    }
                                    §§goto(addr1083);
                                 }
                                 §§goto(addr1009);
                              }
                              §§goto(addr1080);
                           }
                           §§goto(addr1030);
                        }
                        addr621:
                        _loc7_ = §§pop();
                        if(!(_loc16_ && Boolean(this)))
                        {
                           §§push("<SWFLoader noCache=\"false\" name=\"PowerplantBase\" url=\"");
                           if(!(_loc16_ && Boolean(param1)))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc15_)
                              {
                                 §§push(_loc5_.path);
                                 if(_loc15_ || Boolean(this))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc15_ || Boolean(_loc2_))
                                    {
                                       §§push(_loc10_.getCvTagPath("swf/playfield/basements/powerplantBase.swf"));
                                       if(!_loc16_)
                                       {
                                          §§goto(addr669);
                                       }
                                    }
                                    §§goto(addr988);
                                 }
                                 §§goto(addr957);
                              }
                              §§goto(addr846);
                           }
                           §§goto(addr938);
                        }
                        §§goto(addr888);
                     }
                     §§push("<SWFLoader noCache=\"false\" name=\"DecorationBase\" url=\"");
                     if(!_loc16_)
                     {
                        §§goto(addr775);
                     }
                     §§goto(addr879);
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc16_ && Boolean(_loc3_)))
                  {
                     §§push("\" />");
                     if(!(_loc16_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc15_ || Boolean(param1))
                        {
                           §§push(§§pop());
                           if(_loc15_)
                           {
                              §§goto(addr621);
                           }
                           §§goto(addr1122);
                        }
                        §§goto(addr1119);
                     }
                     §§goto(addr896);
                  }
                  §§goto(addr1059);
               }
               §§push(§§pop() + §§pop());
               if(!(_loc16_ && Boolean(param1)))
               {
                  §§goto(addr1218);
               }
               §§goto(addr1268);
            }
            §§push(§§pop());
            if(_loc15_ || Boolean(_loc2_))
            {
               §§goto(addr1179);
            }
            §§goto(addr1187);
         }
      }
   }
}

