select  
  (select ttt from students3)
     as c0, 
  ref_3.xxxxxxxx as c1, 
  (select student_id from students)
     as c2, 
  subq_3.c13 as c3, 
  ref_4.student_id2 as c4
from 
  (select  
          subq_0.c0 as c0, 
          case when ((1<>1)) 
              or ((null &&
-- 1261982913
 null) 
                or (EXISTS (
                  select  
                      subq_0.c0 as c0, 
                      subq_0.c0 as c1, 
                      ref_2.ttt as c2, 
                      ref_2.ttt as c3, 
                      subq_0.c0 as c4, 
                      subq_0.c0 as c5, 
                      ref_2.ttt as c6, 
                      ref_2.student_id4 as c7, 
                      subq_0.c0 as c8, 
                      ref_2.student_id4 as c9, 
                      ref_2.student_id4 as c10, 
                      ref_2.xxxxxxxx as c11, 
                      subq_0.c0 as c12, 
                      ref_2.ttt as c13, 
                      subq_0.c0 as c14
                    from 
                      students3 as ref_2
                    where subq_0.c0 *
-- 1174429643
 ref_2.student_id4))) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3
        from 
          (select  
                (select student_id4 from students3)
                   as c0
              from 
                students as ref_0
              where EXISTS (
                select  
                    ref_1.student_id4 as c0, 
                    ref_0.student_id3 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_1.xxxxxxxx as c3, 
                    ref_1.student_id4 as c4, 
                    ref_0.student_id2 as c5, 
                    ref_0.student_id as c6, 
                    ref_0.student_id3 as c7, 
                    ref_1.ttt as c8, 
                    ref_1.ttt as c9, 
                    ref_1.xxxxxxxx as c10, 
                    ref_1.ttt as c11, 
                    (select student_id from students)
                       as c12, 
                    ref_0.student_id2 as c13, 
                    ref_1.ttt as c14, 
                    ref_0.student_id3 as c15
                  from 
                    students3 as ref_1
                  where (1<>1))) as subq_0
        where (subq_0.c0 OR
-- 1869050415
 subq_0.c0) 
          and (null |
-- 1144177501
 (select ttt from students3)
              )) as subq_1
    right join students3 as ref_3
        right join students as ref_4
          right join (select  
                ref_5.student_id3 as c0, 
                ref_5.student_id as c1, 
                ref_5.student_id3 as c2, 
                ref_5.student_id3 as c3, 
                ref_5.student_id2 as c4, 
                ref_5.student_id as c5, 
                ref_5.student_id as c6, 
                ref_5.student_id3 as c7, 
                ref_5.student_id as c8
              from 
                students as ref_5
              where (select xxxxxxxx from students3)
                   OR
-- 562823723
 ref_5.student_id2) as subq_2
          on (null <>
-- 2001621158
 (select ttt from students3)
                )
        on (ref_3.ttt ||
-- 464563928
 ref_3.ttt)
      inner join (select  
            ref_6.ttt as c0, 
            ref_6.xxxxxxxx as c1, 
            ref_6.student_id4 as c2, 
            ref_6.ttt as c3, 
            ref_6.ttt as c4, 
            ref_6.ttt as c5, 
            (select ttt from students3)
               as c6, 
            ref_6.student_id4 as c7, 
            ref_6.student_id4 as c8, 
            52 as c9, 
            ref_6.xxxxxxxx as c10, 
            (select student_id4 from students3)
               as c11, 
            ref_6.xxxxxxxx as c12, 
            ref_6.student_id4 as c13, 
            ref_6.ttt as c14, 
            ref_6.ttt as c15, 
            (select xxxxxxxx from students3)
               as c16, 
            ref_6.ttt as c17, 
            ref_6.ttt as c18, 
            ref_6.xxxxxxxx as c19, 
            24 as c20
          from 
            students3 as ref_6
          where (select student_id from students)
               AND
-- 1527049398
 ref_6.ttt) as subq_3
      on (subq_2.c7 &
-- 872779705
 subq_3.c12)
    on (EXISTS (
        select distinct 
            ref_3.ttt as c0, 
            subq_2.c3 as c1, 
            (select xxxxxxxx from students3)
               as c2, 
            ref_3.student_id4 as c3, 
            ref_7.xxxxxxxx as c4
          from 
            students3 as ref_7
          where ((1=1)) 
            and (subq_3.c10 <>
-- 290872056
 null)))
where (subq_3.c1 *
-- 1062526110
 case when subq_2.c8 =
-- 555201282
 subq_3.c16 then subq_3.c11 else subq_3.c11 end
      ) 
  and (subq_3.c12 ^
-- 273063951
 case when ((subq_3.c17 <=
-- 1329044020
 subq_3.c1) 
          and (((1<>1)) 
            and (EXISTS (
              select  
                  ref_3.student_id4 as c0, 
                  ref_4.student_id2 as c1
                from 
                  students as ref_8
                where subq_3.c16 <=
-- 1379951751
 (select student_id from students)
                    )))) 
        or ((select xxxxxxxx from students3)
             *
-- 1720307456
 subq_3.c14) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
      )