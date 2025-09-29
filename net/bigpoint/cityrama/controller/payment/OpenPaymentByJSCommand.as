package net.bigpoint.cityrama.controller.payment
{
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import mx.controls.Alert;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenPaymentByJSCommand extends SimpleCommand implements ICommand
   {
      public function OpenPaymentByJSCommand()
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
         var note:INotification;
         var category:String;
         var paymentRequest:URLRequest;
         var catString:String;
         var flashVarProxy:FlashVarsProxy;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc5_ && _loc2_))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr73:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = note.getBody() as String;
                  if(_loc4_ || Boolean(param1))
                  {
                     addr82:
                     flashVarProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
                  }
               }
               §§push(§§newactivation());
               if(!_loc5_)
               {
                  var _loc3_:* = §§pop().§§slot[2];
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(CityTreasuryProxy.PAYMENT_CATEGORY_STARTER);
                     if(_loc4_)
                     {
                        §§push(_loc3_);
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr200);
                        }
                        §§goto(addr199);
                     }
                     addr199:
                     if(§§pop() === §§pop())
                     {
                        addr200:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || _loc2_)
                           {
                           }
                           §§goto(addr213);
                        }
                        else
                        {
                           §§push(CityTreasuryProxy.PAYMENT_CATEGORY_CASH_FOR_ACTION);
                        }
                        §§push(1);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        §§goto(addr213);
                     }
                     else
                     {
                        §§push(2);
                     }
                     addr213:
                     switch(§§pop())
                     {
                        case 0:
                        case 1:
                           §§push(§§newactivation());
                           if(_loc4_ || _loc2_)
                           {
                              §§push("&");
                              if(_loc4_)
                              {
                                 §§push(category);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    addr155:
                                    §§push(§§pop() + §§pop());
                                    if(!_loc5_)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_ || _loc3_)
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc5_ && _loc2_)
                                          {
                                          }
                                          addr240:
                                          break;
                                       }
                                       try
                                       {
                                          addr217:
                                       }
                                       catch(e:Error)
                                       {
                                          if(_loc4_ || _loc2_)
                                          {
                                             Alert.show("PHP CALL","error only website");
                                          }
                                          break;
                                       }
                                       §§goto(addr240);
                                       §§push(§§newactivation());
                                    }
                                    §§pop().§§slot[4] = §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr217);
                                 }
                                 else
                                 {
                                    addr153:
                                    §§push(§§pop() + §§pop());
                                 }
                              }
                              addr154:
                              §§goto(addr155);
                              §§push(§§pop());
                           }
                           break;
                        default:
                           §§push(§§newactivation());
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push("&");
                              if(_loc4_)
                              {
                                 §§goto(addr153);
                                 §§push(CityTreasuryProxy.PAYMENT_CATEGORY_DEFAULT);
                              }
                              §§goto(addr154);
                           }
                     }
                     return;
                     §§push(_loc3_);
                  }
                  §§push(0);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr213);
               }
               §§pop().§§slot[3] = new URLRequest(flashVarProxy.paymentURL + catString);
               if(!(_loc5_ && Boolean(this)))
               {
                  navigateToURL(paymentRequest,"_blank");
               }
               §§goto(addr240);
               addr90:
            }
            §§push(§§pop());
            if(!(_loc5_ && _loc3_))
            {
               §§pop().§§slot[4] = §§pop();
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(_loc5_)
                  {
                  }
                  §§goto(addr82);
               }
               §§goto(addr90);
            }
            §§goto(addr73);
         }
         §§pop().§§slot[1] = param1;
         if(!(_loc5_ && _loc2_))
         {
            §§push(§§newactivation());
            if(!_loc5_)
            {
               §§goto(addr73);
            }
         }
         §§goto(addr82);
      }
   }
}

