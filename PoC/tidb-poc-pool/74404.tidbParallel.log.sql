select  
  35 as c0, 
  YEARWEEK
-- 1330961679
(
    case when (select student_id from students)
           >=
-- 1023457753
 subq_0.c6 then subq_0.c7 else subq_0.c7 end
      ,
    subq_0.c2) as c1, 
  subq_0.c4 as c2, 
  subq_0.c0 as c3, 
  subq_0.c5 as c4, 
  case when null <
-- 601385644
 AES_DECRYPT
-- 1250801052
(
        subq_0.c4,
        subq_0.c4) then subq_0.c5 else subq_0.c5 end
     as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_5.student_id2 as c1, 
        ref_2.student_id3 as c2, 
        ref_4.ttt as c3, 
        ref_5.student_id2 as c4, 
        ref_5.student_id3 as c5, 
        ref_4.ttt as c6, 
        ref_6.student_id3 as c7
      from 
        students as ref_0
              inner join students as ref_1
                left join students as ref_2
                on ((select ttt from students3)
                       /
-- 653468858
 null)
              on (((((select ttt from students3)
                           OR
-- 885799631
 null) 
                      and ((1=1))) 
                    or (EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_2.student_id as c1
                        from 
                          students as ref_3
                        where ((1<>1)) 
                          and ((select xxxxxxxx from students3)
                               !=
-- 2145174067
 ref_2.student_id2)))) 
                  or ((1<>1)))
            left join students3 as ref_4
              left join students as ref_5
              on (ref_4.student_id4 is NULL)
            on (ref_0.student_id2 = ref_4.student_id4 )
          inner join students as ref_6
          on (EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id as c1, 
                  ref_0.student_id as c2
                from 
                  students3 as ref_7
                where ref_7.ttt %
-- 1059961393
 ref_7.ttt))
      where ref_4.xxxxxxxx LIKE
-- 1081174232
 (select xxxxxxxx from students3)
          ) as subq_0
where ((((select xxxxxxxx from students3)
           MOD
-- 1708302647
 (select xxxxxxxx from students3)
          ) 
      or (subq_0.c6 is not NULL)) 
    and (LOWER
-- 554938157
(
        VALUES
-- 335635625
(
          subq_0.c2)) MOD
-- 564325578
 subq_0.c4)) 
  or ((1=1))