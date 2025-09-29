package net.bigpoint.cityrama.controller.friend
{
   import net.bigpoint.cityrama.view.friendBook.FriendPopupMediator;
   import net.bigpoint.cityrama.view.friendBook.FriendsTabMediator;
   import net.bigpoint.cityrama.view.friendBook.InviteTabMediator;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBook;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FriendBookTabChangeCommand extends SimpleCommand
   {
      public function FriendBookTabChangeCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:FriendBook = null;
         var _loc3_:String = null;
         var _loc4_:FriendsTabMediator = null;
         var _loc5_:InviteTabMediator = null;
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            if(!param1.getBody())
            {
            }
            §§goto(addr207);
         }
         _loc2_ = param1.getBody().container as FriendBook;
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            _loc3_ = param1.getBody().content;
         }
         var _loc6_:* = _loc3_;
         if(_loc8_ || Boolean(this))
         {
            §§push(FriendPopupMediator.FRIENDS);
            if(!_loc7_)
            {
               §§push(_loc6_);
               if(!_loc7_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc7_ && Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     §§push(FriendPopupMediator.INVITE);
                     if(_loc7_ && Boolean(this))
                     {
                     }
                     addr190:
                     if(§§pop() !== _loc6_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr205);
                  if(_loc7_ && Boolean(this))
                  {
                  }
                  §§goto(addr205);
               }
               addr174:
               if(§§pop() === §§pop())
               {
                  if(!_loc7_)
                  {
                     §§push(1);
                     if(_loc8_)
                     {
                     }
                  }
                  §§goto(addr205);
               }
               else
               {
                  §§goto(addr190);
                  §§push(FriendPopupMediator.MESSAGES);
               }
               §§goto(addr192);
            }
            §§push(_loc6_);
            if(!_loc7_)
            {
               §§goto(addr174);
            }
            §§goto(addr190);
         }
         §§push(0);
         if(_loc8_ || Boolean(this))
         {
         }
         addr205:
         switch(§§pop())
         {
            case 0:
               _loc4_ = facade.retrieveMediator(FriendsTabMediator.NAME) as FriendsTabMediator;
               if(!_loc4_)
               {
                  if(!_loc7_)
                  {
                     _loc4_ = new FriendsTabMediator(_loc2_);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        facade.registerMediator(_loc4_);
                     }
                  }
                  addr86:
                  break;
               }
               _loc4_.init();
               §§goto(addr86);
            case 1:
               _loc5_ = facade.retrieveMediator(InviteTabMediator.NAME) as InviteTabMediator;
               if(!_loc5_)
               {
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     _loc5_ = new InviteTabMediator(_loc2_);
                     if(_loc8_)
                     {
                        facade.registerMediator(_loc5_);
                     }
                  }
                  addr124:
                  break;
               }
               _loc5_.init();
               §§goto(addr124);
            case 2:
         }
         addr207:
      }
   }
}

