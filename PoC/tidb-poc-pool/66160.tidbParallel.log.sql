select  
  case when subq_1.c3 is NULL then subq_1.c2 else subq_1.c2 end
     as c0, 
  subq_1.c2 as c1, 
  case when subq_1.c1 <>
-- 2141416429
 BIT_LENGTH
-- 490448215
(
        null) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c2, 
  subq_0.c2 as c3, 
  subq_1.c3 as c4, 
  subq_0.c1 as c5, 
  subq_1.c3 as c6
from 
  (select  
          ref_0.ttt as c0, 
          13 as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
            inner join students as ref_1
            on (ref_1.student_id3 |
-- 344323580
 ref_0.student_id4)
        where EXISTS (
          select  
              ref_1.student_id as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_1.student_id as c2, 
              ref_2.student_id2 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id2 as c5
            from 
              students as ref_2
            where (((ref_0.student_id4 <=
-- 1749024605
 ref_0.ttt) 
                  or (ref_0.xxxxxxxx MOD
-- 1519235462
 ref_0.ttt)) 
                or (((1=1)) 
                  and (ref_0.xxxxxxxx <
-- 1333726965
 (select ttt from students3)
                      ))) 
              and (ref_0.xxxxxxxx ||
-- 574027320
 ref_0.ttt))) as subq_0
    right join (select  
          ref_4.student_id2 as c0, 
          ref_3.student_id2 as c1, 
          11 as c2, 
          (select student_id4 from students3)
             as c3
        from 
          students as ref_3
                right join students as ref_4
                on (ref_3.student_id XOR
-- 527281209
 (select xxxxxxxx from students3)
                      )
              left join students as ref_5
              on (null MOD
-- 239306466
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_6
            on (ref_3.student_id2 &
-- 1703387973
 ref_6.ttt)
        where (1=1)) as subq_1
    on (coalesce((select xxxxxxxx from students3)
            ,
          null) *
-- 1475160574
 subq_0.c0)
where case when (select xxxxxxxx from students3)
         XOR
-- 1357195540
 subq_1.c2 then nullif(ln
-- 578001246
(
        case when (select ttt from students3)
               AND
-- 1654017501
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ),
      coalesce(null,
        VALUES
-- 1741152161
(
          subq_1.c2))) else nullif(ln
-- 578001246
(
        case when (select ttt from students3)
               AND
-- 1654017501
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ),
      coalesce(null,
        VALUES
-- 1741152161
(
          subq_1.c2))) end
     <>
-- 17170620
 subq_0.c0