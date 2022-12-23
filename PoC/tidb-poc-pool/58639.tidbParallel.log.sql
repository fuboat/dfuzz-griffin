select  
  case when null ||
-- 1070058320
 subq_2.c3 then ref_0.student_id else ref_0.student_id end
     as c0, 
  (select ttt from students3)
     as c1, 
  subq_1.c1 as c2, 
  ref_0.student_id2 as c3, 
  ref_0.student_id2 as c4, 
  subq_2.c10 as c5, 
  subq_2.c6 as c6, 
  subq_2.c8 as c7, 
  subq_1.c0 as c8
from 
  students as ref_0
      right join (select  
            ref_2.student_id2 as c0, 
            ref_1.student_id as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id3 as c3, 
            (select student_id from students)
               as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id3 as c6, 
            ref_2.student_id as c7
          from 
            students as ref_1
              inner join students as ref_2
              on (((39 <=
-- 240263333
 ref_2.student_id) 
                    or ((select ttt from students3)
                         AND
-- 174542394
 (select ttt from students3)
                        )) 
                  or ((select ttt from students3)
                       XOR
-- 1653754212
 null))
          where (((select xxxxxxxx from students3)
                   &
-- 807869899
 ref_2.student_id3) 
              or ((select ttt from students3)
                   <=
-- 1749024605
 ref_1.student_id)) 
            and ((1=1))) as subq_0
      on ((select ttt from students3)
             AND
-- 1209026776
 subq_0.c2)
    left join (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id3 as c1
          from 
            students as ref_3
              right join students as ref_4
                inner join students as ref_5
                on (ref_5.student_id3 is NULL)
              on (((((1<>1)) 
                      and ((41 is not NULL) 
                        and (((1<>1)) 
                          and (null XOR
-- 225627540
 null)))) 
                    and ((select ttt from students3)
                         |
-- 91431327
 ref_3.student_id)) 
                  and (ref_3.student_id3 is NULL))
          where EXISTS (
            select  
                ref_4.student_id3 as c0, 
                ref_4.student_id as c1, 
                ref_4.student_id2 as c2, 
                ref_4.student_id3 as c3, 
                ref_5.student_id2 as c4, 
                (select student_id from students)
                   as c5, 
                ref_5.student_id2 as c6, 
                ref_6.student_id4 as c7, 
                ref_5.student_id3 as c8, 
                ref_5.student_id2 as c9
              from 
                students3 as ref_6
              where ref_6.ttt *
-- 1927647495
 ref_6.ttt)) as subq_1
      inner join (select  
            ref_7.student_id4 as c0, 
            ref_7.student_id4 as c1, 
            ref_7.ttt as c2, 
            (select ttt from students3)
               as c3, 
            ref_7.student_id4 as c4, 
            ref_7.student_id4 as c5, 
            ref_7.student_id4 as c6, 
            ref_7.student_id4 as c7, 
            ref_7.student_id4 as c8, 
            (select student_id3 from students)
               as c9, 
            ref_7.ttt as c10
          from 
            students3 as ref_7
          where (1=1)) as subq_2
      on (subq_1.c1 is not NULL)
    on (ref_0.student_id = subq_1.c0 )
where (VALUES
-- 1549678649
(
      subq_0.c0) !=
-- 1813284967
 nullif(subq_0.c4,
      subq_0.c6)) 
  or (subq_2.c10 <=
-- 1017309884
 null)