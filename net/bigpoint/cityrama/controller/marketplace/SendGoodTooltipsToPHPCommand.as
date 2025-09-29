package net.bigpoint.cityrama.controller.marketplace
{
   import flash.external.ExternalInterface;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SendGoodTooltipsToPHPCommand extends SimpleCommand implements ICommand
   {
      public function SendGoodTooltipsToPHPCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var note:INotification;
         var configProxy:GameConfigProxy;
         var goodStockProxy:PlayerGoodsStockProxy;
         var jsonObj:Object;
         var goodObjectVo:GoodObjectVo;
         var productName:String;
         var producer:String;
         var consumer:String;
         var toolTipString:String;
         var producerNames:Vector.<String>;
         var prodName:String;
         var consumerNames:Vector.<String>;
         var consName:String;
         var configGood:ConfigGoodDTO;
         var item:ConfigPlayfieldItemDTO;
         var prodStr:String;
         var item2:ConfigPlayfieldItemDTO;
         var conStr:String;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc7_ && Boolean(param1)))
         {
            §§push(null);
            if(!_loc7_)
            {
               §§pop().§§slot[5] = §§pop();
               if(_loc8_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc8_ || _loc3_)
                  {
                     §§push(null);
                     if(_loc8_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(_loc8_)
                        {
                           §§pop().§§slot[6] = §§pop();
                           if(!_loc7_)
                           {
                              §§push(§§newactivation());
                              if(_loc8_ || _loc3_)
                              {
                                 §§push(null);
                                 if(_loc7_ && _loc3_)
                                 {
                                 }
                              }
                              addr243:
                              §§push(null);
                              if(!_loc7_)
                              {
                                 addr246:
                                 §§pop().§§slot[15] = §§pop();
                                 if(_loc7_ && Boolean(param1))
                                 {
                                 }
                                 addr340:
                                 §§push(§§newactivation());
                                 if(_loc8_)
                                 {
                                    addr343:
                                    §§pop().§§slot[3] = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                                    if(_loc8_ || _loc2_)
                                    {
                                       addr358:
                                       §§push(§§newactivation());
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr372);
                                    }
                                    addr371:
                                    addr372:
                                    §§pop().§§slot[4].gl = [];
                                    addr375:
                                    var _loc3_:int = 0;
                                    var _loc4_:* = configProxy.config.goods;
                                    loop0:
                                    while(§§hasnext(_loc4_,_loc3_))
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc7_)
                                       {
                                          §§pop().§§slot[14] = §§nextvalue(_loc3_,_loc4_);
                                          if(!_loc7_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc8_)
                                             {
                                                §§push(§§pop().§§slot[14].sellable);
                                                if(_loc8_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      continue;
                                                   }
                                                   if(!_loc7_)
                                                   {
                                                      §§push(§§newactivation());
                                                      if(!_loc7_)
                                                      {
                                                         §§pop().§§slot[5] = goodStockProxy.getGoodByConfigId(configGood.id);
                                                         if(!_loc7_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(!_loc7_)
                                                            {
                                                               §§push(LocaUtils);
                                                               §§push("rcl.goods.goodname");
                                                               §§push("rcl.goods.goodname.");
                                                               if(!_loc7_)
                                                               {
                                                                  §§push(§§pop() + configGood.localeId);
                                                               }
                                                               §§push(§§pop().getString(§§pop(),§§pop()));
                                                               if(!(_loc7_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc8_ || Boolean(this))
                                                                  {
                                                                  }
                                                                  addr1128:
                                                                  §§push(§§pop());
                                                                  if(_loc8_ || Boolean(param1))
                                                                  {
                                                                     addr1136:
                                                                     §§pop().§§slot[9] = §§pop();
                                                                     if(_loc7_ && Boolean(this))
                                                                     {
                                                                     }
                                                                     addr1271:
                                                                     jsonObj.gl.push({
                                                                        "cid":goodObjectVo.config.id,
                                                                        "text":toolTipString
                                                                     });
                                                                     addr1270:
                                                                     continue;
                                                                  }
                                                                  addr1233:
                                                                  §§push(§§pop());
                                                                  if(!_loc7_)
                                                                  {
                                                                     §§pop().§§slot[9] = §§pop();
                                                                     if(!(_loc8_ || Boolean(_loc3_)))
                                                                     {
                                                                        continue;
                                                                     }
                                                                     addr1244:
                                                                  }
                                                                  else
                                                                  {
                                                                     addr1267:
                                                                     §§pop().§§slot[9] = §§pop();
                                                                     if(_loc7_)
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  §§goto(addr1270);
                                                               }
                                                               §§pop().§§slot[6] = §§pop();
                                                               if(_loc8_)
                                                               {
                                                               }
                                                               addr463:
                                                               §§push(§§newactivation());
                                                               if(!(_loc7_ && _loc2_))
                                                               {
                                                                  §§push("");
                                                                  if(_loc8_ || Boolean(param1))
                                                                  {
                                                                     addr479:
                                                                     §§pop().§§slot[8] = §§pop();
                                                                     if(!(_loc7_ && Boolean(this)))
                                                                     {
                                                                        §§push(§§newactivation());
                                                                        if(_loc7_)
                                                                        {
                                                                        }
                                                                        addr526:
                                                                        §§pop().§§slot[10] = new Vector.<String>();
                                                                        if(_loc8_ || Boolean(this))
                                                                        {
                                                                           §§push(0);
                                                                           if(!(_loc7_ && _loc2_))
                                                                           {
                                                                              var _loc5_:* = §§pop();
                                                                              if(_loc8_)
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                                 if(!_loc7_)
                                                                                 {
                                                                                    §§push(§§pop().§§slot[5]);
                                                                                    if(_loc8_)
                                                                                    {
                                                                                       var _loc6_:* = §§pop().producer;
                                                                                       if(_loc7_ && Boolean(this))
                                                                                       {
                                                                                       }
                                                                                       loop1:
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(§§hasnext(_loc6_,_loc5_));
                                                                                          if(!(_loc7_ && Boolean(this)))
                                                                                          {
                                                                                             if(!§§pop())
                                                                                             {
                                                                                                if(_loc8_)
                                                                                                {
                                                                                                   if(!(_loc7_ && Boolean(_loc3_)))
                                                                                                   {
                                                                                                      if(!_loc7_)
                                                                                                      {
                                                                                                         §§push(0);
                                                                                                         if(_loc8_ || Boolean(this))
                                                                                                         {
                                                                                                            _loc5_ = §§pop();
                                                                                                            if(_loc8_)
                                                                                                            {
                                                                                                               §§push(§§newactivation());
                                                                                                               if(_loc8_ || Boolean(_loc3_))
                                                                                                               {
                                                                                                               }
                                                                                                               addr962:
                                                                                                               _loc6_ = §§pop().§§slot[12];
                                                                                                               if(_loc8_ || Boolean(param1))
                                                                                                               {
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     §§push(§§hasnext(_loc6_,_loc5_));
                                                                                                                     break loop1;
                                                                                                                  }
                                                                                                                  addr1054:
                                                                                                               }
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  §§goto(addr1054);
                                                                                                               }
                                                                                                               addr1029:
                                                                                                            }
                                                                                                            addr1057:
                                                                                                            if(_loc7_ && _loc2_)
                                                                                                            {
                                                                                                               continue loop0;
                                                                                                            }
                                                                                                            addr1065:
                                                                                                         }
                                                                                                         addr846:
                                                                                                         _loc5_ = §§pop();
                                                                                                         if(_loc8_)
                                                                                                         {
                                                                                                            §§push(§§newactivation());
                                                                                                            if(!(_loc7_ && _loc2_))
                                                                                                            {
                                                                                                               §§push(§§pop().§§slot[5]);
                                                                                                            }
                                                                                                            §§goto(addr962);
                                                                                                         }
                                                                                                         §§goto(addr1057);
                                                                                                      }
                                                                                                      §§goto(addr1270);
                                                                                                   }
                                                                                                   addr954:
                                                                                                   if(!_loc7_)
                                                                                                   {
                                                                                                      addr957:
                                                                                                      §§push(0);
                                                                                                   }
                                                                                                   §§goto(addr1065);
                                                                                                }
                                                                                                addr1056:
                                                                                                §§goto(addr1057);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc8_)
                                                                                                {
                                                                                                   §§pop().§§slot[15] = §§nextvalue(_loc5_,_loc6_);
                                                                                                   if(!_loc7_)
                                                                                                   {
                                                                                                      §§push(§§newactivation());
                                                                                                      if(_loc8_ || Boolean(param1))
                                                                                                      {
                                                                                                         §§push(LocaUtils);
                                                                                                         §§push("rcl.playfielditems.name");
                                                                                                         §§push("rcl.playfielditems.name.");
                                                                                                         if(!(_loc7_ && Boolean(this)))
                                                                                                         {
                                                                                                            §§push(§§pop() + item.localeId);
                                                                                                         }
                                                                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                                                                         if(_loc8_)
                                                                                                         {
                                                                                                            §§push(§§pop());
                                                                                                         }
                                                                                                         §§pop().§§slot[11] = §§pop();
                                                                                                         if(_loc7_ && Boolean(param1))
                                                                                                         {
                                                                                                            continue;
                                                                                                         }
                                                                                                         §§push(§§newactivation());
                                                                                                         if(_loc7_ && Boolean(_loc3_))
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      addr634:
                                                                                                      §§pop().§§slot[10].push(prodName);
                                                                                                   }
                                                                                                   continue;
                                                                                                }
                                                                                                if(§§pop().§§slot[10].indexOf(prodName) != -1)
                                                                                                {
                                                                                                   continue;
                                                                                                }
                                                                                                if(_loc7_ && _loc2_)
                                                                                                {
                                                                                                   continue;
                                                                                                }
                                                                                                §§goto(addr634);
                                                                                                §§push(§§newactivation());
                                                                                             }
                                                                                          }
                                                                                          break;
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             §§goto(addr1056);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§push(§§newactivation());
                                                                                             if(_loc8_)
                                                                                             {
                                                                                                §§push(§§nextvalue(_loc5_,_loc6_));
                                                                                                if(!_loc7_)
                                                                                                {
                                                                                                   §§pop().§§slot[18] = §§pop();
                                                                                                   if(!_loc8_)
                                                                                                   {
                                                                                                      continue;
                                                                                                   }
                                                                                                   §§push(§§newactivation());
                                                                                                   if(_loc8_ || Boolean(this))
                                                                                                   {
                                                                                                      if(§§pop().§§slot[8] == "")
                                                                                                      {
                                                                                                         if(_loc8_ || Boolean(this))
                                                                                                         {
                                                                                                            §§push(§§newactivation());
                                                                                                            if(_loc7_)
                                                                                                            {
                                                                                                            }
                                                                                                            addr1032:
                                                                                                            §§push(§§pop().§§slot[8]);
                                                                                                            if(_loc8_ || _loc2_)
                                                                                                            {
                                                                                                            }
                                                                                                            §§pop().§§slot[8] = §§pop();
                                                                                                            continue;
                                                                                                         }
                                                                                                         §§goto(addr1029);
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§push(§§newactivation());
                                                                                                      }
                                                                                                   }
                                                                                                   §§push(§§newactivation());
                                                                                                   if(!_loc7_)
                                                                                                   {
                                                                                                      §§push(§§pop().§§slot[18]);
                                                                                                      if(!_loc7_)
                                                                                                      {
                                                                                                         §§push(§§pop());
                                                                                                         if(_loc8_ || _loc2_)
                                                                                                         {
                                                                                                            §§pop().§§slot[8] = §§pop();
                                                                                                            if(_loc7_ && Boolean(_loc3_))
                                                                                                            {
                                                                                                               continue;
                                                                                                            }
                                                                                                            §§goto(addr962);
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§goto(addr1032);
                                                                                                   }
                                                                                                   §§goto(addr1032);
                                                                                                }
                                                                                                §§push(§§pop() + ", ");
                                                                                                if(_loc8_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§push(§§pop() + conStr);
                                                                                                }
                                                                                                §§goto(addr1032);
                                                                                                §§push(§§pop());
                                                                                             }
                                                                                             §§goto(addr1032);
                                                                                             §§push(§§newactivation());
                                                                                          }
                                                                                       }
                                                                                       addr1055:
                                                                                    }
                                                                                    _loc6_ = §§pop().consumer;
                                                                                    if(_loc7_)
                                                                                    {
                                                                                    }
                                                                                    loop5:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§hasnext(_loc6_,_loc5_));
                                                                                       if(!(_loc7_ && Boolean(this)))
                                                                                       {
                                                                                          while(true)
                                                                                          {
                                                                                             if(!§§pop())
                                                                                             {
                                                                                                if(!_loc7_)
                                                                                                {
                                                                                                   addr946:
                                                                                                   if(_loc8_ || _loc2_)
                                                                                                   {
                                                                                                      §§goto(addr954);
                                                                                                   }
                                                                                                   §§goto(addr1057);
                                                                                                }
                                                                                                §§goto(addr1056);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc8_ || Boolean(param1))
                                                                                                {
                                                                                                   §§pop().§§slot[17] = §§nextvalue(_loc5_,_loc6_);
                                                                                                   if(!(_loc7_ && Boolean(this)))
                                                                                                   {
                                                                                                      §§push(§§newactivation());
                                                                                                      if(_loc7_)
                                                                                                      {
                                                                                                      }
                                                                                                      addr922:
                                                                                                      if(§§pop().§§slot[12].indexOf(consName) != -1)
                                                                                                      {
                                                                                                         continue loop5;
                                                                                                      }
                                                                                                      if(_loc7_)
                                                                                                      {
                                                                                                         continue loop5;
                                                                                                      }
                                                                                                   }
                                                                                                   addr931:
                                                                                                   consumerNames.push(consName);
                                                                                                   continue loop5;
                                                                                                }
                                                                                                §§push(LocaUtils);
                                                                                                §§push("rcl.playfielditems.name");
                                                                                                §§push("rcl.playfielditems.name.");
                                                                                                if(!(_loc7_ && _loc2_))
                                                                                                {
                                                                                                   §§push(§§pop() + item2.localeId);
                                                                                                }
                                                                                                §§push(§§pop().getString(§§pop(),§§pop()));
                                                                                                if(!_loc7_)
                                                                                                {
                                                                                                   §§push(§§pop());
                                                                                                }
                                                                                                §§pop().§§slot[13] = §§pop();
                                                                                                if(!(_loc8_ || Boolean(param1)))
                                                                                                {
                                                                                                   continue loop5;
                                                                                                }
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc8_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   §§goto(addr922);
                                                                                                }
                                                                                                §§goto(addr931);
                                                                                             }
                                                                                          }
                                                                                          addr943:
                                                                                       }
                                                                                       §§goto(addr1055);
                                                                                    }
                                                                                 }
                                                                                 _loc6_ = §§pop().§§slot[10];
                                                                                 if(_loc8_)
                                                                                 {
                                                                                    loop6:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§hasnext(_loc6_,_loc5_));
                                                                                       if(!(_loc7_ && Boolean(_loc3_)))
                                                                                       {
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(_loc8_)
                                                                                             {
                                                                                                if(!(_loc7_ && Boolean(_loc3_)))
                                                                                                {
                                                                                                   if(!_loc7_)
                                                                                                   {
                                                                                                      addr810:
                                                                                                      §§push(§§newactivation());
                                                                                                      if(_loc7_ && Boolean(this))
                                                                                                      {
                                                                                                      }
                                                                                                      §§pop().§§slot[12] = new Vector.<String>();
                                                                                                      if(!_loc7_)
                                                                                                      {
                                                                                                         §§push(0);
                                                                                                         if(!_loc7_)
                                                                                                         {
                                                                                                            §§goto(addr846);
                                                                                                         }
                                                                                                      }
                                                                                                      addr795:
                                                                                                   }
                                                                                                   §§goto(addr1270);
                                                                                                }
                                                                                                §§goto(addr954);
                                                                                             }
                                                                                             §§goto(addr946);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§push(§§newactivation());
                                                                                             if(!(_loc7_ && Boolean(param1)))
                                                                                             {
                                                                                                §§push(§§nextvalue(_loc5_,_loc6_));
                                                                                                if(_loc8_)
                                                                                                {
                                                                                                   §§pop().§§slot[16] = §§pop();
                                                                                                   if(_loc7_ && Boolean(param1))
                                                                                                   {
                                                                                                   }
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§newactivation());
                                                                                                      if(!_loc8_)
                                                                                                      {
                                                                                                         while(true)
                                                                                                         {
                                                                                                            §§push(§§newactivation());
                                                                                                         }
                                                                                                         addr750:
                                                                                                      }
                                                                                                      addr751:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         §§push(§§pop().§§slot[7]);
                                                                                                         if(_loc8_ || _loc2_)
                                                                                                         {
                                                                                                            while(true)
                                                                                                            {
                                                                                                               §§push(§§pop() + ", ");
                                                                                                               if(_loc8_ || _loc2_)
                                                                                                               {
                                                                                                                  §§push(§§pop() + prodStr);
                                                                                                               }
                                                                                                               §§push(§§pop());
                                                                                                            }
                                                                                                            addr759:
                                                                                                         }
                                                                                                         addr772:
                                                                                                         while(true)
                                                                                                         {
                                                                                                            §§pop().§§slot[7] = §§pop();
                                                                                                            continue loop6;
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   addr728:
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   §§pop().§§slot[7] = §§pop();
                                                                                                   if(_loc7_)
                                                                                                   {
                                                                                                      continue loop6;
                                                                                                   }
                                                                                                   while(true)
                                                                                                   {
                                                                                                      continue loop6;
                                                                                                   }
                                                                                                }
                                                                                                addr745:
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(§§newactivation());
                                                                                                if(!(_loc7_ && Boolean(this)))
                                                                                                {
                                                                                                   §§push(§§pop().§§slot[16]);
                                                                                                   if(!_loc7_)
                                                                                                   {
                                                                                                      §§push(§§pop());
                                                                                                      if(!_loc8_)
                                                                                                      {
                                                                                                         §§goto(addr759);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr745);
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§goto(addr751);
                                                                                                }
                                                                                             }
                                                                                             addr731:
                                                                                          }
                                                                                       }
                                                                                       break;
                                                                                    }
                                                                                    §§goto(addr943);
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§newactivation());
                                                                                    if(!(_loc7_ && Boolean(_loc3_)))
                                                                                    {
                                                                                       if(§§pop().§§slot[7] == "")
                                                                                       {
                                                                                          if(!_loc7_)
                                                                                          {
                                                                                             §§goto(addr728);
                                                                                          }
                                                                                          §§goto(addr748);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(§§newactivation());
                                                                                       }
                                                                                       §§goto(addr750);
                                                                                    }
                                                                                    §§goto(addr731);
                                                                                 }
                                                                              }
                                                                              addr961:
                                                                              §§goto(addr962);
                                                                              §§push(§§newactivation());
                                                                           }
                                                                           _loc5_ = §§pop();
                                                                           if(!_loc7_)
                                                                           {
                                                                              §§goto(addr961);
                                                                           }
                                                                           §§goto(addr1057);
                                                                        }
                                                                        §§goto(addr1244);
                                                                     }
                                                                     addr1083:
                                                                     §§push(§§newactivation());
                                                                     if(!(_loc7_ && Boolean(_loc3_)))
                                                                     {
                                                                        addr1092:
                                                                        §§push(§§pop().§§slot[5].config.isConstructionGood);
                                                                        if(!(_loc7_ && _loc2_))
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc7_ && Boolean(_loc3_))
                                                                              {
                                                                                 continue;
                                                                              }
                                                                              §§push(§§newactivation());
                                                                              if(!(_loc8_ || Boolean(this)))
                                                                              {
                                                                                 addr1153:
                                                                                 §§push(§§pop().§§slot[7]);
                                                                                 if(!(_loc7_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(" - ");
                                                                                    if(_loc8_ || Boolean(param1))
                                                                                    {
                                                                                       §§push(§§pop() == §§pop());
                                                                                       if(_loc8_ || Boolean(_loc3_))
                                                                                       {
                                                                                       }
                                                                                       addr1186:
                                                                                       §§pop();
                                                                                       if(_loc7_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr1199:
                                                                                    §§push(§§pop() == §§pop());
                                                                                 }
                                                                                 §§goto(addr1199);
                                                                                 §§push(" - ");
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(§§newactivation());
                                                                              if(_loc8_ || Boolean(this))
                                                                              {
                                                                                 §§goto(addr1153);
                                                                              }
                                                                           }
                                                                           addr1211:
                                                                           §§push(LocaUtils);
                                                                           §§push("rcl.tooltips.storageBook");
                                                                           §§push("rcl.tooltips.storageBook.detailInfo.");
                                                                           if(_loc8_ || Boolean(_loc3_))
                                                                           {
                                                                              §§push(§§pop() + goodObjectVo.localeId);
                                                                           }
                                                                           §§push(§§pop().getString(§§pop(),§§pop()));
                                                                           if(!(_loc7_ && Boolean(_loc3_)))
                                                                           {
                                                                              §§goto(addr1233);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr1266:
                                                                              §§push(§§pop());
                                                                           }
                                                                           §§goto(addr1267);
                                                                        }
                                                                        if(§§pop())
                                                                        {
                                                                           if(!_loc8_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(§§newactivation());
                                                                           if(_loc8_)
                                                                           {
                                                                              addr1248:
                                                                              §§push(LocaUtils.getString("rcl.tooltips.storageBook","rcl.tooltips.storageBook.detailInfo",[productName,producer,consumer]));
                                                                              if(_loc8_ || Boolean(param1))
                                                                              {
                                                                                 §§goto(addr1266);
                                                                              }
                                                                              §§goto(addr1267);
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  addr498:
                                                                  §§pop().§§slot[9] = §§pop();
                                                                  if(_loc8_)
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(_loc7_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                     §§goto(addr1211);
                                                                  }
                                                                  §§goto(addr1244);
                                                               }
                                                               §§goto(addr1271);
                                                            }
                                                            §§push(§§pop().§§slot[5]);
                                                            if(!_loc7_)
                                                            {
                                                               if(§§pop().producer.length > 0)
                                                               {
                                                                  if(_loc8_)
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(_loc8_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr526);
                                                                     }
                                                                     §§goto(addr1248);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(§§newactivation());
                                                                  if(!_loc7_)
                                                                  {
                                                                     addr1075:
                                                                     §§push(" - ");
                                                                     if(!_loc7_)
                                                                     {
                                                                        §§pop().§§slot[7] = §§pop();
                                                                        if(_loc8_ || _loc2_)
                                                                        {
                                                                           §§goto(addr810);
                                                                        }
                                                                        addr827:
                                                                        §§push(§§newactivation());
                                                                        if(_loc7_ && Boolean(this))
                                                                        {
                                                                           addr1074:
                                                                           §§push(" - ");
                                                                        }
                                                                     }
                                                                     §§pop().§§slot[8] = §§pop();
                                                                     if(!(_loc7_ && Boolean(this)))
                                                                     {
                                                                        §§goto(addr1083);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr810);
                                                            }
                                                            addr821:
                                                            if(§§pop().consumer.length > 0)
                                                            {
                                                               if(!_loc7_)
                                                               {
                                                                  §§goto(addr827);
                                                               }
                                                               §§goto(addr957);
                                                            }
                                                            else
                                                            {
                                                               §§push(§§newactivation());
                                                               if(!(_loc7_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr1074);
                                                               }
                                                            }
                                                            §§goto(addr1271);
                                                         }
                                                         §§push(§§newactivation());
                                                         if(!_loc7_)
                                                         {
                                                            §§push("");
                                                            if(!_loc7_)
                                                            {
                                                               §§pop().§§slot[7] = §§pop();
                                                               if(!(_loc7_ && _loc2_))
                                                               {
                                                                  §§goto(addr463);
                                                               }
                                                               §§goto(addr795);
                                                            }
                                                            §§goto(addr479);
                                                         }
                                                      }
                                                      §§push(§§pop().§§slot[5]);
                                                      if(_loc8_)
                                                      {
                                                         §§goto(addr821);
                                                      }
                                                      §§goto(addr1092);
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc8_ || _loc2_)
                                                   {
                                                      §§goto(addr1153);
                                                      §§push(§§pop().§§slot[8]);
                                                   }
                                                   §§goto(addr1271);
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc7_ && _loc2_))
                                                   {
                                                      §§goto(addr1186);
                                                   }
                                                }
                                                §§goto(addr1092);
                                             }
                                             §§push(LocaUtils.getString("rcl.tooltips.storageBook","rcl.tooltips.storageBook.detailInfo.constructionGood",[productName,producer]));
                                             if(_loc8_)
                                             {
                                                §§goto(addr1128);
                                             }
                                             §§goto(addr1136);
                                          }
                                          §§push(§§newactivation());
                                          if(_loc8_ || Boolean(this))
                                          {
                                             §§goto(addr1211);
                                          }
                                          else
                                          {
                                             §§goto(addr1248);
                                          }
                                       }
                                       §§push("");
                                       if(_loc8_ || Boolean(param1))
                                       {
                                          §§goto(addr498);
                                       }
                                       §§goto(addr1075);
                                    }
                                    if(!(_loc7_ && _loc2_))
                                    {
                                       try
                                       {
                                          ExternalInterface.call("setMarketInfo",jsonObj);
                                       }
                                       catch(e:Error)
                                       {
                                       }
                                       §§goto(addr1320);
                                    }
                                    addr1320:
                                    return;
                                    §§push(§§newactivation());
                                 }
                                 §§pop().§§slot[4] = {};
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    §§goto(addr371);
                                 }
                                 §§goto(addr375);
                              }
                              addr302:
                              §§pop().§§slot[18] = §§pop();
                              addr301:
                              if(_loc8_)
                              {
                                 addr305:
                                 §§push(§§newactivation());
                                 if(!(_loc7_ && _loc3_))
                                 {
                                    addr313:
                                    §§pop().§§slot[1] = param1;
                                    if(_loc8_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc8_ || _loc2_)
                                       {
                                          addr325:
                                          §§pop().§§slot[2] = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                                          if(_loc8_ || Boolean(this))
                                          {
                                             §§goto(addr340);
                                          }
                                       }
                                       §§goto(addr372);
                                    }
                                    §§goto(addr371);
                                 }
                                 §§goto(addr340);
                              }
                              §§goto(addr358);
                           }
                           §§push(§§newactivation());
                           if(!_loc7_)
                           {
                              §§push(null);
                              if(!_loc7_)
                              {
                                 addr261:
                                 §§push(§§pop());
                                 if(!_loc7_)
                                 {
                                    addr264:
                                    §§pop().§§slot[16] = §§pop();
                                    if(!_loc7_)
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc7_ && _loc2_))
                                       {
                                          addr275:
                                          §§push(null);
                                          if(_loc7_ && _loc3_)
                                          {
                                          }
                                          §§goto(addr301);
                                       }
                                    }
                                    §§goto(addr343);
                                 }
                                 §§goto(addr302);
                              }
                              §§pop().§§slot[17] = §§pop();
                              if(_loc8_ || _loc2_)
                              {
                                 addr292:
                                 §§push(§§newactivation());
                                 if(!(_loc7_ && _loc2_))
                                 {
                                    §§goto(addr302);
                                    §§push(null);
                                 }
                                 §§goto(addr343);
                              }
                           }
                           §§goto(addr340);
                        }
                        addr180:
                        §§pop().§§slot[11] = §§pop();
                        if(_loc8_)
                        {
                           §§push(§§newactivation());
                           if(!(_loc7_ && _loc2_))
                           {
                              §§push(null);
                              if(!_loc7_)
                              {
                                 §§pop().§§slot[12] = §§pop();
                                 if(_loc8_ || Boolean(this))
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc7_)
                                    {
                                       addr206:
                                       §§push(null);
                                       if(_loc8_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr261);
                                    }
                                    §§goto(addr243);
                                 }
                                 addr235:
                                 §§push(§§newactivation());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§goto(addr243);
                                 }
                              }
                              §§push(§§pop());
                              if(_loc8_)
                              {
                                 addr217:
                                 §§pop().§§slot[13] = §§pop();
                                 if(_loc8_)
                                 {
                                 }
                                 §§goto(addr305);
                              }
                              §§goto(addr264);
                           }
                           §§goto(addr275);
                        }
                        §§goto(addr358);
                     }
                     addr103:
                     §§push(§§pop());
                     if(_loc8_ || Boolean(param1))
                     {
                        §§pop().§§slot[8] = §§pop();
                        if(!(_loc7_ && _loc3_))
                        {
                           §§push(§§newactivation());
                           if(_loc8_)
                           {
                              §§push(null);
                              if(_loc8_)
                              {
                                 addr125:
                                 §§push(§§pop());
                                 if(_loc8_)
                                 {
                                 }
                                 §§goto(addr180);
                              }
                              §§goto(addr246);
                           }
                           addr164:
                           §§push(null);
                           if(_loc8_ || Boolean(param1))
                           {
                              §§push(§§pop());
                              if(_loc8_ || Boolean(this))
                              {
                                 §§goto(addr180);
                              }
                              §§goto(addr217);
                           }
                           §§goto(addr261);
                        }
                        §§goto(addr305);
                     }
                     §§pop().§§slot[9] = §§pop();
                     if(!(_loc7_ && _loc3_))
                     {
                        §§push(§§newactivation());
                        if(_loc8_ || Boolean(param1))
                        {
                           §§push(null);
                           if(_loc8_ || _loc2_)
                           {
                              §§pop().§§slot[10] = §§pop();
                              if(_loc8_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc7_ && _loc2_))
                                 {
                                    §§goto(addr164);
                                 }
                                 §§goto(addr325);
                              }
                              §§goto(addr292);
                           }
                           §§goto(addr243);
                        }
                        §§goto(addr206);
                     }
                     §§goto(addr246);
                  }
                  addr228:
                  §§push(null);
                  if(_loc8_)
                  {
                     §§pop().§§slot[14] = §§pop();
                     if(_loc8_)
                     {
                        §§goto(addr235);
                     }
                     §§goto(addr292);
                  }
                  §§goto(addr261);
               }
               §§push(§§newactivation());
               if(_loc8_ || _loc2_)
               {
                  §§goto(addr228);
               }
               §§goto(addr313);
            }
            §§push(§§pop());
            if(_loc8_ || Boolean(this))
            {
               §§pop().§§slot[7] = §§pop();
               if(_loc8_)
               {
                  §§push(§§newactivation());
                  if(_loc7_ && _loc2_)
                  {
                  }
                  §§goto(addr343);
               }
               §§goto(addr358);
            }
            §§goto(addr217);
         }
         §§push(null);
         if(!(_loc7_ && Boolean(this)))
         {
            §§goto(addr103);
         }
         §§goto(addr125);
      }
   }
}

