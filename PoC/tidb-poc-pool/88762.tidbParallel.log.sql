WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    subq_0.c7 as c1, 
    subq_0.c3 as c2, 
    subq_0.c6 as c3, 
    LOWER
-- 2044264156
(
      (select ttt from students3)
        ) as c4, 
    subq_0.c5 as c5, 
    nullif(subq_0.c8,
      subq_0.c1) as c6, 
    subq_0.c3 as c7, 
    subq_0.c0 as c8
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id3 as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_1.student_id as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id2 as c8
        from 
          students3 as ref_0
            inner join students as ref_1
            on ((ref_1.student_id2 <
-- 1284337230
 ref_0.student_id4) 
                or ((select xxxxxxxx from students3)
                     &
-- 1189610362
 ref_1.student_id2))
        where (ref_0.xxxxxxxx OR
-- 1627330987
 ref_0.xxxxxxxx) 
          and (EXISTS (
            select  
                ref_2.ttt as c0, 
                ref_0.ttt as c1, 
                ref_1.student_id3 as c2, 
                1 as c3, 
                ref_2.ttt as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_1.student_id2 as c6, 
                ref_0.ttt as c7, 
                ref_0.xxxxxxxx as c8, 
                (select student_id from students)
                   as c9, 
                ref_2.xxxxxxxx as c10, 
                ref_2.ttt as c11, 
                ref_1.student_id3 as c12, 
                ref_2.ttt as c13, 
                ref_0.ttt as c14, 
                93 as c15, 
                ref_2.ttt as c16, 
                (select student_id from students)
                   as c17, 
                ref_1.student_id3 as c18, 
                ref_2.student_id4 as c19, 
                ref_1.student_id as c20, 
                ref_0.student_id4 as c21
              from 
                students3 as ref_2
              where ref_0.xxxxxxxx <=
-- 1727638891
 ref_1.student_id))) as subq_0
  where case when subq_0.c5 <=
-- 1217576665
 subq_0.c5 then subq_0.c7 else subq_0.c7 end
       XOR
-- 1430545304
 subq_0.c8), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    ref_5.xxxxxxxx as c1, 
    subq_1.c2 as c2
  from 
    (select  
              ref_3.student_id4 as c0, 
              ref_3.student_id4 as c1, 
              ref_3.student_id4 as c2, 
              ref_3.xxxxxxxx as c3, 
              ref_3.student_id4 as c4, 
              ref_3.ttt as c5, 
              ref_3.student_id4 as c6, 
              ref_3.student_id4 as c7
            from 
              students3 as ref_3
            where (1=1)) as subq_1
        left join students as ref_4
        on ((select xxxxxxxx from students3)
               is NULL)
      inner join students3 as ref_5
      on (subq_1.c3 is NULL)
  where ((ref_4.student_id >=
-- 1500121246
 subq_1.c3) 
      or ((subq_1.c3 !=
-- 1104877168
 ref_5.ttt) 
        or (ref_5.ttt ||
-- 1855118471
 subq_1.c5))) 
    or ((((subq_1.c3 <=
-- 1502603152
 subq_1.c5) 
          and (ref_5.ttt *
-- 1508988127
 subq_1.c0)) 
        or (((select student_id3 from students)
               is NULL) 
          or ((1<>1)))) 
      and (ref_5.student_id4 is NULL))), 

jennifer_2 AS (select  
    ref_6.student_id3 as c0, 
    ref_6.student_id2 as c1, 
    ref_6.student_id as c2, 
    ref_6.student_id as c3, 
    ref_6.student_id as c4, 
    ref_6.student_id as c5, 
    ref_6.student_id3 as c6, 
    ref_6.student_id3 as c7, 
    ref_6.student_id3 as c8, 
    ref_6.student_id as c9
  from 
    students as ref_6
  where ((select xxxxxxxx from students3)
         >=
-- 1423310283
 TIMEDIFF
-- 1925370437
(
        ref_6.student_id2,
        ref_6.student_id)) 
    and (ref_6.student_id2 <
-- 1284337230
 ref_6.student_id)), 

jennifer_3 AS (select  
    ref_8.student_id as c0, 
    36 as c1, 
    ref_7.ttt as c2, 
    ref_8.student_id as c3, 
    ref_7.student_id4 as c4, 
    ref_8.student_id3 as c5, 
    ref_7.xxxxxxxx as c6
  from 
    students3 as ref_7
      inner join students as ref_8
      on (ref_7.student_id4 = ref_8.student_id )
  where ref_7.xxxxxxxx MOD
-- 129716373
 ref_7.xxxxxxxx)
select  
    ref_12.student_id as c0, 
    case when ref_9.student_id4 is not NULL then ref_9.xxxxxxxx else ref_9.xxxxxxxx end
       as c1, 
    ref_9.student_id4 as c2, 
    ref_10.student_id3 as c3, 
    ref_12.student_id3 as c4
  from 
    students3 as ref_9
        inner join students as ref_10
        on ((1<>1))
      right join students3 as ref_11
        inner join students as ref_12
        on (ref_11.student_id4 = ref_12.student_id )
      on (ref_12.student_id2 is NULL)
  where ((ref_10.student_id3 >=
-- 1500121246
 VALUES
-- 51903100
(
          ref_11.ttt)) 
      or (ref_11.ttt *
-- 1508988127
 ref_12.student_id2)) 
    and (ref_11.ttt =
-- 1341143203
 ref_11.xxxxxxxx)
