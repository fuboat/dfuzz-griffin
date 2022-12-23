select  
  subq_0.c0 as c0, 
  ref_0.student_id2 as c1, 
  ref_2.student_id3 as c2, 
  ref_0.student_id as c3, 
  ref_1.student_id as c4, 
  case when (((((ref_0.student_id3 MOD
-- 1647613592
 null) 
              and (ref_1.student_id3 /
-- 325234047
 null)) 
            and (ref_1.student_id <
-- 1610885833
 (select xxxxxxxx from students3)
                )) 
          and (null <=
-- 2049417898
 (select xxxxxxxx from students3)
              )) 
        and (((1<>1)) 
          and ((select xxxxxxxx from students3)
               ||
-- 469493775
 null))) 
      and (case when (EXISTS (
              select  
                  (select student_id3 from students)
                     as c0, 
                  ref_2.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_2.student_id as c3, 
                  ref_2.student_id3 as c4, 
                  ref_6.student_id as c5, 
                  ref_0.student_id3 as c6, 
                  ref_1.student_id2 as c7, 
                  ref_2.student_id3 as c8, 
                  ref_0.student_id2 as c9, 
                  ref_6.student_id3 as c10, 
                  ref_0.student_id as c11, 
                  ref_0.student_id2 as c12, 
                  ref_1.student_id2 as c13
                from 
                  students as ref_6
                where ref_0.student_id is not NULL)) 
            and ((select xxxxxxxx from students3)
                 !=
-- 850331271
 (select ttt from students3)
                ) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           >=
-- 2036858009
 null) then ref_2.student_id else ref_2.student_id end
     as c5
from 
  students as ref_0
        inner join students as ref_1
        on (ref_1.student_id %
-- 282033336
 ref_0.student_id2)
      right join students as ref_2
      on ((select xxxxxxxx from students3)
             <>
-- 914176848
 (select xxxxxxxx from students3)
            )
    right join (select  
          ref_4.student_id2 as c0
        from 
          students as ref_3
            inner join students as ref_4
            on (((((ref_3.student_id LIKE
-- 37750445
 ref_4.student_id2) 
                      or ((select ttt from students3)
                           =
-- 701314692
 (select ttt from students3)
                          )) 
                    and (null !=
-- 1564867705
 ref_3.student_id)) 
                  or ((select ttt from students3)
                       >=
-- 1184141656
 ref_4.student_id)) 
                or (((((1<>1)) 
                      and (((select xxxxxxxx from students3)
                             OR
-- 1171879907
 (select xxxxxxxx from students3)
                            ) 
                        and (((ref_4.student_id =
-- 272807722
 null) 
                            or (((1=1)) 
                              and ((1=1)))) 
                          or ((select ttt from students3)
                               >
-- 2083516567
 ref_3.student_id2)))) 
                    and (ref_4.student_id3 >
-- 1989376720
 33)) 
                  or (EXISTS (
                    select  
                        ref_3.student_id3 as c0, 
                        ref_5.student_id as c1, 
                        ref_4.student_id3 as c2, 
                        ref_5.student_id as c3, 
                        ref_4.student_id2 as c4, 
                        ref_4.student_id as c5, 
                        82 as c6, 
                        ref_4.student_id3 as c7, 
                        ref_3.student_id as c8, 
                        ref_3.student_id2 as c9
                      from 
                        students as ref_5
                      where (select ttt from students3)
                           *
-- 669065093
 null))))
        where null %
-- 1635711305
 case when ref_3.student_id >
-- 1989376720
 ref_3.student_id3 then null else null end
            ) as subq_0
    on (ref_0.student_id2 = subq_0.c0 )
where case when (1<>1) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     ^
-- 345500907
 nullif(YEARWEEK
-- 1954258411
(
      null,
      coalesce(null,
        VALUES
-- 217911928
(
          ref_2.student_id2))),
    case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )